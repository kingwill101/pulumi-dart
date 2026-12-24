// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_desktopvirtualization_application_group_application_group_args_doc}
/// The set of arguments for ApplicationGroup.
/// {@endtemplate}
/// {@macro pulumi_desktopvirtualization_application_group_application_group_args_doc}
class const ApplicationGroupArgs({
  /// Option to set the display name for the default sessionDesktop desktop when `type` is set to `Desktop`. A value here is mandatory for connections to the desktop using the Windows 365 portal. Without it the connection will hang at 'Loading Client'.
  final pulumi.Input<String?>? defaultDesktopDisplayName,

  /// Option to set a description for the Virtual Desktop Application Group.
  final pulumi.Input<String?>? description,

  /// Option to set a friendly name for the Virtual Desktop Application Group.
  final pulumi.Input<String?>? friendlyName,

  /// Resource ID for a Virtual Desktop Host Pool to associate with the Virtual Desktop Application Group. Changing the name forces a new resource to be created.
  required final pulumi.Input<String> hostPoolId,

  /// The location/region where the Virtual Desktop Application Group is located. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the Virtual Desktop Application Group. Changing the name forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group in which to create the Virtual Desktop Application Group. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Type of Virtual Desktop Application Group. Valid options are `RemoteApp` or `Desktop` application groups. Changing this forces a new resource to be created.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultDesktopDisplayName': ?defaultDesktopDisplayName,
      'description': ?description,
      'friendlyName': ?friendlyName,
      'hostPoolId': hostPoolId,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultDesktopDisplayName: pulumi.decodeOptionalInput(
        map['defaultDesktopDisplayName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      hostPoolId: pulumi.decodeInput(map['hostPoolId'], pulumi.decodeString),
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
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
