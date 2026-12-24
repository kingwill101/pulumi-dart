// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The linked integration runtime information.
class const LinkedIntegrationRuntimeResponse({
  /// The creating time of the linked integration runtime.
  required final pulumi.Input<String> createTime,

  /// The location of the data factory for which the linked integration runtime belong to.
  required final pulumi.Input<String> dataFactoryLocation,

  /// The name of the data factory for which the linked integration runtime belong to.
  required final pulumi.Input<String> dataFactoryName,

  /// The name of the linked integration runtime.
  required final pulumi.Input<String> name,

  /// The subscription ID for which the linked integration runtime belong to.
  required final pulumi.Input<String> subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': createTime,
      'dataFactoryLocation': dataFactoryLocation,
      'dataFactoryName': dataFactoryName,
      'name': name,
      'subscriptionId': subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      dataFactoryLocation: pulumi.decodeInput(
        map['dataFactoryLocation'],
        pulumi.decodeString,
      ),
      dataFactoryName: pulumi.decodeInput(
        map['dataFactoryName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      subscriptionId: pulumi.decodeInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
