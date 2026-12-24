// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AddonConfigGatewayPluginAddonConfigGatewayPluginConfigApigeeXHybridConfigEnvironmentFilter({
  /// Indicates if this filter should match all environments or only a subset of environments.
  final pulumi.Input<bool?>? allEnvironments,

  /// If provided, only environments in this list are matched.
  final pulumi.Input<List<String>?>? environments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allEnvironments': ?allEnvironments,
      'environments': ?environments,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allEnvironments: pulumi.decodeOptionalInput(
        map['allEnvironments'],
        pulumi.decodeBool,
      ),
      environments: pulumi.decodeOptionalInput(
        map['environments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
