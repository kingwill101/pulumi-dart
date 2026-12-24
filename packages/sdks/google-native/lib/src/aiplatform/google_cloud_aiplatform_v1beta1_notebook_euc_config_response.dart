// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The euc configuration of NotebookRuntimeTemplate.
class const GoogleCloudAiplatformV1beta1NotebookEucConfigResponse({
  /// Whether ActAs check is bypassed for service account attached to the VM. If false, we need ActAs check for the default Compute Engine Service account. When a Runtime is created, a VM is allocated using Default Compute Engine Service Account. Any user requesting to use this Runtime requires Service Account User (ActAs) permission over this SA. If true, Runtime owner is using EUC and does not require the above permission as VM no longer use default Compute Engine SA, but a P4SA.
  required final pulumi.Input<bool> bypassActasCheck,

  /// Input only. Whether EUC is disabled in this NotebookRuntimeTemplate. In proto3, the default value of a boolean is false. In this way, by default EUC will be enabled for NotebookRuntimeTemplate.
  required final pulumi.Input<bool> eucDisabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bypassActasCheck': bypassActasCheck,
      'eucDisabled': eucDisabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bypassActasCheck: pulumi.decodeInput(
        map['bypassActasCheck'],
        pulumi.decodeBool,
      ),
      eucDisabled: pulumi.decodeInput(map['eucDisabled'], pulumi.decodeBool),
    );
  }
}
