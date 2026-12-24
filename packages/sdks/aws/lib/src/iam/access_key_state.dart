// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AccessKey resources.
class const AccessKeyState({
  /// Date and time in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8) that the access key was created.
  final pulumi.Input<String?>? createDate,

  /// Encrypted secret, base64 encoded, if `pgpKey` was specified. This attribute is not available for imported resources. The encrypted secret may be decrypted using the command line.
  final pulumi.Input<String?>? encryptedSecret,

  /// Encrypted SES SMTP password, base64 encoded, if `pgpKey` was specified. This attribute is not available for imported resources. The encrypted password may be decrypted using the command line.
  final pulumi.Input<String?>? encryptedSesSmtpPasswordV4,

  /// Fingerprint of the PGP key used to encrypt the secret. This attribute is not available for imported resources.
  final pulumi.Input<String?>? keyFingerprint,

  /// Either a base-64 encoded PGP public key, or a keybase username in the form `keybase:some_person_that_exists`, for use in the `encryptedSecret` output attribute. If providing a base-64 encoded PGP public key, make sure to provide the "raw" version and not the "armored" one (e.g. avoid passing the `-a` option to `gpg --export`).
  final pulumi.Input<String?>? pgpKey,

  /// Secret access key. This attribute is not available for imported resources. Note that this will be written to the state file. If you use this, please protect your backend state file judiciously. Alternatively, you may supply a `pgpKey` instead, which will prevent the secret from being stored in plaintext, at the cost of preventing the use of the secret key in automation.
  final pulumi.Input<String?>? secret,

  /// Secret access key converted into an SES SMTP password by applying [AWS's documented Sigv4 conversion algorithm](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/smtp-credentials.html#smtp-credentials-convert). This attribute is not available for imported resources. As SigV4 is region specific, valid Provider regions are `ap-south-1`, `ap-southeast-2`, `eu-central-1`, `eu-west-1`, `us-east-1` and `us-west-2`. See current [AWS SES regions](https://docs.aws.amazon.com/general/latest/gr/rande.html#ses_region).
  final pulumi.Input<String?>? sesSmtpPasswordV4,

  /// Access key status to apply. Defaults to `Active`. Valid values are `Active` and `Inactive`.
  final pulumi.Input<String?>? status,

  /// IAM user to associate with this access key.
  final pulumi.Input<String?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createDate': ?createDate,
      'encryptedSecret': ?encryptedSecret,
      'encryptedSesSmtpPasswordV4': ?encryptedSesSmtpPasswordV4,
      'keyFingerprint': ?keyFingerprint,
      'pgpKey': ?pgpKey,
      'secret': ?secret,
      'sesSmtpPasswordV4': ?sesSmtpPasswordV4,
      'status': ?status,
      'user': ?user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createDate: pulumi.decodeOptionalInput(
        map['createDate'],
        pulumi.decodeString,
      ),
      encryptedSecret: pulumi.decodeOptionalInput(
        map['encryptedSecret'],
        pulumi.decodeString,
      ),
      encryptedSesSmtpPasswordV4: pulumi.decodeOptionalInput(
        map['encryptedSesSmtpPasswordV4'],
        pulumi.decodeString,
      ),
      keyFingerprint: pulumi.decodeOptionalInput(
        map['keyFingerprint'],
        pulumi.decodeString,
      ),
      pgpKey: pulumi.decodeOptionalInput(map['pgpKey'], pulumi.decodeString),
      secret: pulumi.decodeOptionalInput(map['secret'], pulumi.decodeString),
      sesSmtpPasswordV4: pulumi.decodeOptionalInput(
        map['sesSmtpPasswordV4'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeString),
    );
  }
}
