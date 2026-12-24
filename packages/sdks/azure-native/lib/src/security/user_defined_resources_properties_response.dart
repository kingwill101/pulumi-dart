// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of the IoT Security solution's user defined resources.
class const UserDefinedResourcesPropertiesResponse({
  /// Azure Resource Graph query which represents the security solution's user defined resources. Required to start with "where type != "Microsoft.Devices/IotHubs""
  required final pulumi.Input<String> query,

  /// List of Azure subscription ids on which the user defined resources query should be executed.
  required final pulumi.Input<List<String>> querySubscriptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'query': query,
      'querySubscriptions': querySubscriptions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      query: pulumi.decodeInput(map['query'], pulumi.decodeString),
      querySubscriptions: pulumi.decodeInput(
        map['querySubscriptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
