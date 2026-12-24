// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_properties.dart';

/// {@template pulumi_agfoodplatform_extension_args_doc}
/// The set of arguments for Extension.
/// {@endtemplate}
/// {@macro pulumi_agfoodplatform_extension_args_doc}
class const ExtensionArgs({
  /// Additional Api Properties.
  final pulumi.Input<Map<String, ApiProperties>?>? additionalApiProperties,

  /// DataManagerForAgriculture resource name.
  required final pulumi.Input<String> dataManagerForAgricultureResourceName,

  /// Id of extension resource.
  final pulumi.Input<String?>? extensionId,

  /// Extension Version.
  final pulumi.Input<String?>? extensionVersion,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalApiProperties':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ApiProperties>,
            Map<String, Map<String, dynamic>>
          >(
            additionalApiProperties,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ApiProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataManagerForAgricultureResourceName':
          dataManagerForAgricultureResourceName,
      'extensionId': ?extensionId,
      'extensionVersion': ?extensionVersion,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalApiProperties: pulumi.decodeOptionalInput(
        map['additionalApiProperties'],
        (value) => pulumi.decodeObjectMap(value, ApiProperties.fromMap),
      ),
      dataManagerForAgricultureResourceName: pulumi.decodeInput(
        map['dataManagerForAgricultureResourceName'],
        pulumi.decodeString,
      ),
      extensionId: pulumi.decodeOptionalInput(
        map['extensionId'],
        pulumi.decodeString,
      ),
      extensionVersion: pulumi.decodeOptionalInput(
        map['extensionVersion'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
