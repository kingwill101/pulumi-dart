// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Domain purchase consent object, representing acceptance of applicable legal agreements.
class const DomainPurchaseConsent({
  /// Timestamp when the agreements were accepted.
  final pulumi.Input<String?>? agreedAt,

  /// Client IP address.
  final pulumi.Input<String?>? agreedBy,

  /// List of applicable legal agreement keys. This list can be retrieved using ListLegalAgreements API under &lt;code&gt;TopLevelDomain&lt;/code&gt; resource.
  final pulumi.Input<List<String>?>? agreementKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agreedAt': ?agreedAt,
      'agreedBy': ?agreedBy,
      'agreementKeys': ?agreementKeys,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agreedAt: pulumi.decodeOptionalInput(
        map['agreedAt'],
        pulumi.decodeString,
      ),
      agreedBy: pulumi.decodeOptionalInput(
        map['agreedBy'],
        pulumi.decodeString,
      ),
      agreementKeys: pulumi.decodeOptionalInput(
        map['agreementKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
