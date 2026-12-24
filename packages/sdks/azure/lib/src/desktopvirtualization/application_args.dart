// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_desktopvirtualization_application_application_args_doc}
/// The set of arguments for Application.
/// {@endtemplate}
/// {@macro pulumi_desktopvirtualization_application_application_args_doc}
class const ApplicationArgs({
  /// Resource ID for a Virtual Desktop Application Group to associate with the Virtual Desktop Application. Changing this forces a new resource to be created.
  required final pulumi.Input<String> applicationGroupId,

  /// Specifies whether this published application can be launched with command line arguments provided by the client, command line arguments specified at publish time, or no command line arguments at all. Possible values include: `DoNotAllow`, `Allow`, `Require`.
  required final pulumi.Input<String> commandLineArgumentPolicy,

  /// Command Line Arguments for Virtual Desktop Application.
  final pulumi.Input<String?>? commandLineArguments,

  /// Option to set a description for the Virtual Desktop Application.
  final pulumi.Input<String?>? description,

  /// Option to set a friendly name for the Virtual Desktop Application.
  final pulumi.Input<String?>? friendlyName,

  /// The index of the icon you wish to use.
  final pulumi.Input<int?>? iconIndex,

  /// Specifies the path for an icon which will be used for this Virtual Desktop Application.
  final pulumi.Input<String?>? iconPath,

  /// The name of the Virtual Desktop Application. Changing the name forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The file path location of the app on the Virtual Desktop OS.
  required final pulumi.Input<String> path,

  /// Specifies whether to show the RemoteApp program in the RD Web Access server.
  final pulumi.Input<bool?>? showInPortal,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationGroupId': applicationGroupId,
      'commandLineArgumentPolicy': commandLineArgumentPolicy,
      'commandLineArguments': ?commandLineArguments,
      'description': ?description,
      'friendlyName': ?friendlyName,
      'iconIndex': ?iconIndex,
      'iconPath': ?iconPath,
      'name': ?name,
      'path': path,
      'showInPortal': ?showInPortal,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationGroupId: pulumi.decodeInput(
        map['applicationGroupId'],
        pulumi.decodeString,
      ),
      commandLineArgumentPolicy: pulumi.decodeInput(
        map['commandLineArgumentPolicy'],
        pulumi.decodeString,
      ),
      commandLineArguments: pulumi.decodeOptionalInput(
        map['commandLineArguments'],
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
      iconIndex: pulumi.decodeOptionalInput(map['iconIndex'], pulumi.decodeInt),
      iconPath: pulumi.decodeOptionalInput(
        map['iconPath'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      showInPortal: pulumi.decodeOptionalInput(
        map['showInPortal'],
        pulumi.decodeBool,
      ),
    );
  }
}
