// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_attach_package_properties.dart';

/// {@template pulumi_desktopvirtualization_app_attach_package_args_doc}
/// The set of arguments for AppAttachPackage.
/// {@endtemplate}
/// {@macro pulumi_desktopvirtualization_app_attach_package_args_doc}
class const AppAttachPackageArgs({
  /// The name of the App Attach package
  final pulumi.Input<String?>? appAttachPackageName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Detailed properties for App Attach Package
  required final pulumi.Input<AppAttachPackageProperties> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appAttachPackageName': ?appAttachPackageName,
      'location': ?location,
      'properties':
          pulumi.Input.mapInputValue<
            AppAttachPackageProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appAttachPackageName: pulumi.decodeOptionalInput(
        map['appAttachPackageName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        AppAttachPackageProperties.fromMap,
      ),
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
