// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the required information to reference a compute gallery application
/// version
class const VMGalleryApplicationResponse({
  /// Optional, Specifies the uri to an azure blob that will replace the default
  /// configuration for the package if provided
  final pulumi.Input<String?>? configurationReference,

  /// If set to true, when a new Gallery Application version is available in PIR/SIG,
  /// it will be automatically updated for the VM/VMSS
  final pulumi.Input<bool?>? enableAutomaticUpgrade,

  /// Optional, Specifies the order in which the packages have to be installed
  final pulumi.Input<int?>? order,

  /// Specifies the GalleryApplicationVersion resource id on the form of
  /// /subscriptions/{SubscriptionId}/resourceGroups/{ResourceGroupName}/providers/Microsoft.Compute/galleries/{galleryName}/applications/{application}/versions/{version}
  required final pulumi.Input<String> packageReferenceId,

  /// Optional, Specifies a passthrough value for more generic context.
  final pulumi.Input<String?>? tags,

  /// Optional, If true, any failure for any operation in the VmApplication will fail
  /// the deployment
  final pulumi.Input<bool?>? treatFailureAsDeploymentFailure,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationReference': ?configurationReference,
      'enableAutomaticUpgrade': ?enableAutomaticUpgrade,
      'order': ?order,
      'packageReferenceId': packageReferenceId,
      'tags': ?tags,
      'treatFailureAsDeploymentFailure': ?treatFailureAsDeploymentFailure,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationReference: pulumi.decodeOptionalInput(
        map['configurationReference'],
        pulumi.decodeString,
      ),
      enableAutomaticUpgrade: pulumi.decodeOptionalInput(
        map['enableAutomaticUpgrade'],
        pulumi.decodeBool,
      ),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeInt),
      packageReferenceId: pulumi.decodeInput(
        map['packageReferenceId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(map['tags'], pulumi.decodeString),
      treatFailureAsDeploymentFailure: pulumi.decodeOptionalInput(
        map['treatFailureAsDeploymentFailure'],
        pulumi.decodeBool,
      ),
    );
  }
}
