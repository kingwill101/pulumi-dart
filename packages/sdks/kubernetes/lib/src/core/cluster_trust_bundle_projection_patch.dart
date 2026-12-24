// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/label_selector_patch.dart';

/// ClusterTrustBundleProjection describes how to select a set of ClusterTrustBundle objects and project their contents into the pod filesystem.
class const ClusterTrustBundleProjectionPatch({
  /// Select all ClusterTrustBundles that match this label selector.  Only has effect if signerName is set.  Mutually-exclusive with name.  If unset, interpreted as "match nothing".  If set but empty, interpreted as "match everything".
  final pulumi.Input<LabelSelectorPatch?>? labelSelector,

  /// Select a single ClusterTrustBundle by object name.  Mutually-exclusive with signerName and labelSelector.
  final pulumi.Input<String?>? name,

  /// If true, don't block pod startup if the referenced ClusterTrustBundle(s) aren't available.  If using name, then the named ClusterTrustBundle is allowed not to exist.  If using signerName, then the combination of signerName and labelSelector is allowed to match zero ClusterTrustBundles.
  final pulumi.Input<bool?>? optional,

  /// Relative path from the volume root to write the bundle.
  final pulumi.Input<String?>? path,

  /// Select all ClusterTrustBundles that match this signer name. Mutually-exclusive with name.  The contents of all selected ClusterTrustBundles will be unified and deduplicated.
  final pulumi.Input<String?>? signerName,

  /// user is Optional: The owner UID of the created file. If specified, the item-level user field takes precedence over defaultUser. (Alpha) This field requires the AtomicWriteVolumeUserFields feature gate to be enabled.
  final pulumi.Input<int?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'labelSelector':
          ?pulumi.Input.mapOptionalInputValue<
            LabelSelectorPatch,
            Map<String, dynamic>
          >(labelSelector, (value) => value.toMap()),
      'name': ?name,
      'optional': ?optional,
      'path': ?path,
      'signerName': ?signerName,
      'user': ?user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labelSelector: pulumi.decodeOptionalObjectInput(
        map['labelSelector'],
        LabelSelectorPatch.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      optional: pulumi.decodeOptionalInput(map['optional'], pulumi.decodeBool),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      signerName: pulumi.decodeOptionalInput(
        map['signerName'],
        pulumi.decodeString,
      ),
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeInt),
    );
  }
}
