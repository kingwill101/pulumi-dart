// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationOptionalClaimsAccessToken({
  /// List of additional properties of the claim. If a property exists in this list, it modifies the behaviour of the optional claim. Possible values are: `cloudDisplayname`, `dnsDomainAndSamAccountName`, `emitAsRoles`, `includeExternallyAuthenticatedUpnWithoutHash`, `includeExternallyAuthenticatedUpn`, `maxSizeLimit`, `netbiosDomainAndSamAccountName`, `onPremiseSecurityIdentifier`, `samAccountName`, and `useGuid`.
  final pulumi.Input<List<String>?>? additionalProperties,

  /// Whether the claim specified by the client is necessary to ensure a smooth authorization experience.
  final pulumi.Input<bool?>? essential,

  /// The name of the optional claim.
  required final pulumi.Input<String> name,

  /// The source of the claim. If `source` is absent, the claim is a predefined optional claim. If `source` is `user`, the value of `name` is the extension property from the user object.
  final pulumi.Input<String?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalProperties': ?additionalProperties,
      'essential': ?essential,
      'name': name,
      'source': ?source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalProperties: pulumi.decodeOptionalInput(
        map['additionalProperties'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      essential: pulumi.decodeOptionalInput(
        map['essential'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
    );
  }
}
