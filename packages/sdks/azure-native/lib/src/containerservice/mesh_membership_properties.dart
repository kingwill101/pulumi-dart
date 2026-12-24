// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Mesh membership properties of a managed cluster.
class const MeshMembershipProperties({
  /// The ARM resource id for the managed mesh member. This is of the form: '/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.AppLink/applinks/{appLinkName}/appLinkMembers/{appLinkMemberName}'. Visit https://aka.ms/applink for more information.
  required final pulumi.Input<String> managedMeshID,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'managedMeshID': managedMeshID};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedMeshID: pulumi.decodeInput(
        map['managedMeshID'],
        pulumi.decodeString,
      ),
    );
  }
}
