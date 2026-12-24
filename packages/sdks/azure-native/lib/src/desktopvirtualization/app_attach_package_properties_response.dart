// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_attach_package_info_properties_response.dart';

/// Schema for App Attach Package properties.
class const AppAttachPackagePropertiesResponse({
  /// Parameter indicating how the health check should behave if this package fails staging
  final pulumi.Input<String?>? failHealthCheckOnStagingFailure,

  /// List of Hostpool resource Ids.
  final pulumi.Input<List<String>?>? hostPoolReferences,

  /// Detailed properties for App Attach Package
  final pulumi.Input<AppAttachPackageInfoPropertiesResponse?>? image,

  /// URL path to certificate name located in keyVault
  final pulumi.Input<String?>? keyVaultURL,

  /// The provisioning state of the App Attach Package.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failHealthCheckOnStagingFailure': ?failHealthCheckOnStagingFailure,
      'hostPoolReferences': ?hostPoolReferences,
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            AppAttachPackageInfoPropertiesResponse,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'keyVaultURL': ?keyVaultURL,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failHealthCheckOnStagingFailure: pulumi.decodeOptionalInput(
        map['failHealthCheckOnStagingFailure'],
        pulumi.decodeString,
      ),
      hostPoolReferences: pulumi.decodeOptionalInput(
        map['hostPoolReferences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        AppAttachPackageInfoPropertiesResponse.fromMap,
      ),
      keyVaultURL: pulumi.decodeOptionalInput(
        map['keyVaultURL'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
