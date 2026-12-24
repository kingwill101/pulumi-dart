// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyGrantDetailCreateProjectFromProjectProfile({
  /// Whether to include child domain units.
  final pulumi.Input<bool?>? includeChildDomainUnits,

  /// List of project profile identifiers.
  final pulumi.Input<List<String>?>? projectProfiles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includeChildDomainUnits': ?includeChildDomainUnits,
      'projectProfiles': ?projectProfiles,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includeChildDomainUnits: pulumi.decodeOptionalInput(
        map['includeChildDomainUnits'],
        pulumi.decodeBool,
      ),
      projectProfiles: pulumi.decodeOptionalInput(
        map['projectProfiles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
