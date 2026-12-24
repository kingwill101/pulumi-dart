// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDataMaskingPolicy.
class const GetDataMaskingPolicyResult({
  /// The list of the application principals. This is a legacy parameter and is no longer used.
  final String? applicationPrincipals,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The state of the data masking policy.
  final String? dataMaskingState,

  /// The list of the exempt principals. Specifies the semicolon-separated list of database users for which the data masking policy does not apply. The specified users receive data results without masking for all of the database queries.
  final String? exemptPrincipals,

  /// Resource ID.
  final String? id,

  /// The kind of Data Masking Policy. Metadata, used for Azure portal.
  final String? kind,

  /// The location of the data masking policy.
  final String? location,

  /// The masking level. This is a legacy parameter and is no longer used.
  final String? maskingLevel,

  /// Resource name.
  final String? name,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationPrincipals': ?applicationPrincipals,
      'azureApiVersion': ?azureApiVersion,
      'dataMaskingState': ?dataMaskingState,
      'exemptPrincipals': ?exemptPrincipals,
      'id': ?id,
      'kind': ?kind,
      'location': ?location,
      'maskingLevel': ?maskingLevel,
      'name': ?name,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationPrincipals: pulumi.decodeOptional(
        map['applicationPrincipals'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      dataMaskingState: pulumi.decodeOptional(
        map['dataMaskingState'],
        pulumi.decodeString,
      ),
      exemptPrincipals: pulumi.decodeOptional(
        map['exemptPrincipals'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maskingLevel: pulumi.decodeOptional(
        map['maskingLevel'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
