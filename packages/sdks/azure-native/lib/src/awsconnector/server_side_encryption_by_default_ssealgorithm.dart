import 'package:pulumi/pulumi.dart' as pulumi;

/// Server-side encryption algorithm to use for the default encryption.
enum ServerSideEncryptionByDefaultSSEAlgorithm(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aES256("AES256"),
  awsKms("aws:kms"),
  awsKmsDsse("aws:kms:dsse");

  static ServerSideEncryptionByDefaultSSEAlgorithm fromValue(String value) =>
      switch (value) {
        "AES256" => .aES256,
        "aws:kms" => .awsKms,
        "aws:kms:dsse" => .awsKmsDsse,
        _ => throw ArgumentError(
          'Unknown ServerSideEncryptionByDefaultSSEAlgorithm value: $value',
        ),
      };
}
