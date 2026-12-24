// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEmailIdentityDkimSigningAttribute({
  /// [Easy DKIM] The key length of the DKIM key pair in use.
  required final pulumi.Input<String> currentSigningKeyLength,

  /// [Bring Your Own DKIM] Private key used to generate DKIM signatures.
  required final pulumi.Input<String> domainSigningPrivateKey,

  /// [Bring Your Own DKIM] Selector added to the DNS configuration for the domain.
  required final pulumi.Input<String> domainSigningSelector,

  /// [Easy DKIM] The last time a key pair was generated for this identity.
  required final pulumi.Input<String> lastKeyGenerationTimestamp,

  /// [Easy DKIM] The key length of the future DKIM key pair to be generated. This can be changed at most once per day.
  required final pulumi.Input<String> nextSigningKeyLength,

  /// String that indicates how DKIM was configured for the identity. `AWS_SES` indicates that DKIM was configured for the identity by using Easy DKIM. `EXTERNAL` indicates that DKIM was configured for the identity by using Bring Your Own DKIM (BYODKIM).
  required final pulumi.Input<String> signingAttributesOrigin,

  /// Whether or not Amazon SES has successfully located the DKIM records in the DNS records for the domain. See the [AWS SES API v2 Reference](https://docs.aws.amazon.com/ses/latest/APIReference-V2/API_DkimAttributes.html#SES-Type-DkimAttributes-Status) for supported statuses.
  required final pulumi.Input<String> status,

  /// If you used Easy DKIM to configure DKIM authentication for the domain, then this object contains a set of unique strings that you use to create a set of CNAME records that you add to the DNS configuration for your domain. When Amazon SES detects these records in the DNS configuration for your domain, the DKIM authentication process is complete. If you configured DKIM authentication for the domain by providing your own public-private key pair, then this object contains the selector for the public key.
  required final pulumi.Input<List<String>> tokens,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentSigningKeyLength': currentSigningKeyLength,
      'domainSigningPrivateKey': domainSigningPrivateKey,
      'domainSigningSelector': domainSigningSelector,
      'lastKeyGenerationTimestamp': lastKeyGenerationTimestamp,
      'nextSigningKeyLength': nextSigningKeyLength,
      'signingAttributesOrigin': signingAttributesOrigin,
      'status': status,
      'tokens': tokens,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentSigningKeyLength: pulumi.decodeInput(
        map['currentSigningKeyLength'],
        pulumi.decodeString,
      ),
      domainSigningPrivateKey: pulumi.decodeInput(
        map['domainSigningPrivateKey'],
        pulumi.decodeString,
      ),
      domainSigningSelector: pulumi.decodeInput(
        map['domainSigningSelector'],
        pulumi.decodeString,
      ),
      lastKeyGenerationTimestamp: pulumi.decodeInput(
        map['lastKeyGenerationTimestamp'],
        pulumi.decodeString,
      ),
      nextSigningKeyLength: pulumi.decodeInput(
        map['nextSigningKeyLength'],
        pulumi.decodeString,
      ),
      signingAttributesOrigin: pulumi.decodeInput(
        map['signingAttributesOrigin'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      tokens: pulumi.decodeInput(
        map['tokens'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
