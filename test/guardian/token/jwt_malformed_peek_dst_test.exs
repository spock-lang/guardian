defmodule Guardian.Token.JwtMalformedPeekDstTest do
  use ExUnit.Case, async: true
  alias Guardian.Token.Jwt

  defmodule Impl do
    use Guardian, otp_app: :guardian, issuer: "my_app", secret_key: "secret_key_for_test_1234567890"
    def subject_for_token(r, _), do: {:ok, to_string(r)}
    def resource_from_claims(%{"sub" => s}), do: {:ok, s}
  end

  test "peek/2 returns nil and decode_token/3 returns {:error, :invalid_token} on malformed JWTs" do
    for bad <- ["not.a.jwt", "bnVsbA.bnVsbA.sig", "WzFd.WzFd.sig", "e30.e30.", :not_a_binary] do
      assert Jwt.peek(Impl, bad) == nil
      assert Jwt.decode_token(Impl, bad, []) == {:error, :invalid_token}
    end
  end
end
