defmodule Guardian.Token.JwtAuthTimeDriftDstTest do
  use ExUnit.Case, async: true
  alias Guardian.Token.Jwt.Verify

  defmodule Impl do
    use Guardian, otp_app: :guardian, issuer: "my_app", secret_key: "secret_key_for_test_1234567890", allowed_drift: 10_000
    def subject_for_token(r, _), do: {:ok, to_string(r)}
    def resource_from_claims(%{"sub" => s}), do: {:ok, s}
  end

  test "verify_claim/4 accepts auth_time when auth_time + max_age is within allowed_drift" do
    now = Guardian.timestamp()
    claims = %{"auth_time" => now - 65}

    assert {:ok, ^claims} = Verify.verify_claim(Impl, "auth_time", claims, max_age: {60, :seconds})
    assert {:error, :token_expired} = Verify.verify_claim(Impl, "auth_time", %{"auth_time" => now - 80}, max_age: {60, :seconds})
  end
end
