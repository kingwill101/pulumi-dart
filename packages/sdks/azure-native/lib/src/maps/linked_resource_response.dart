// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Linked resource is reference to a resource deployed in an Azure subscription, add the linked resource `uniqueName` value as an optional parameter for operations on Azure Maps Geospatial REST APIs.
class const LinkedResourceResponse({
  /// ARM resource id in the form: '/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.Storage/accounts/{storageName}'.
  required final pulumi.Input<String> id,

  /// A provided name which uniquely identifies the linked resource.
  required final pulumi.Input<String> uniqueName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'uniqueName': uniqueName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      uniqueName: pulumi.decodeInput(map['uniqueName'], pulumi.decodeString),
    );
  }
}
