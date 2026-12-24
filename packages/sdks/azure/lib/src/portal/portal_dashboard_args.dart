// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_portal_portal_dashboard_portal_dashboard_args_doc}
/// The set of arguments for PortalDashboard.
/// {@endtemplate}
/// {@macro pulumi_portal_portal_dashboard_portal_dashboard_args_doc}
class const PortalDashboardArgs({
  /// JSON data representing dashboard body. See above for details on how to obtain this from the Portal.
  required final pulumi.Input<String> dashboardProperties,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the Shared Dashboard. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** You can specify a tag with the key `hidden-title` to set a more user-friendly title for this Dashboard.
  final pulumi.Input<String?>? name,

  /// The name of the resource group in which to create the dashboard. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dashboardProperties': dashboardProperties,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dashboardProperties: pulumi.decodeInput(
        map['dashboardProperties'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
