// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// PSC settings for a Cloud SQL instance.
class const PscConfigSqladminV1beta4({
  /// Optional. The list of consumer projects that are allow-listed for PSC connections to this instance. This instance can be connected to with PSC from any network in these projects. Each consumer project in this list may be represented by a project number (numeric) or by a project id (alphanumeric).
  final pulumi.Input<List<String>?>? allowedConsumerProjects,

  /// Whether PSC connectivity is enabled for this instance.
  final pulumi.Input<bool?>? pscEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedConsumerProjects': ?allowedConsumerProjects,
      'pscEnabled': ?pscEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedConsumerProjects: pulumi.decodeOptionalInput(
        map['allowedConsumerProjects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pscEnabled: pulumi.decodeOptionalInput(
        map['pscEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
