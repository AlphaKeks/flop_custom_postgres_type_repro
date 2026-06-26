defmodule Postgrex.Extensions.SemVer do
  @moduledoc false

  use Postgrex.BinaryExtension,
    # https://github.com/theory/pg-semver/blob/f8c003fae3365fbe96fe6f4944578680f55e6d63/src/semver.c.in#L352-L374
    send: "semver_send"

  import Postgrex.BinaryUtils, warn: false

  def encode(_) do
    quote location: :keep do
      %Version{} = version ->
        encoded = Version.to_string(version)
        <<byte_size(encoded) + 1::int32(), 1::int8(), encoded::binary>>

      other ->
        raise DBConnection.EncodeError, Postgrex.Utils.encode_msg(other, Version)
    end
  end

  def decode(_) do
    quote location: :keep do
      <<len::int32(), 1::int8(), encoded::binary(len - 1)>> ->
        Version.parse!(encoded)
    end
  end
end
