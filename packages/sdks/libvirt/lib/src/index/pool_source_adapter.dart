// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pool_source_adapter_parent_addr.dart';

class const PoolSourceAdapter({
  /// Indicates whether the adapter is managed by the virtualization framework.
  final pulumi.Input<bool?>? managed,

  /// Sets the name of the adapter for identification purposes.
  final pulumi.Input<String?>? name,

  /// Specifies the parent identifier of the adapter if applicable, linking it to a higher-level entity.
  final pulumi.Input<String?>? parent,

  /// Provides the address details of the adapter's parent device.
  final pulumi.Input<PoolSourceAdapterParentAddr?>? parentAddr,

  /// Sets the type of the adapter being used for the storage source connection.
  final pulumi.Input<String?>? type,

  /// Defines the World Wide Name for the node of the adapter used in the storage source context.
  final pulumi.Input<String?>? wwnn,

  /// Configures the World Wide Name for the portal of the adapter connected to the storage source.
  final pulumi.Input<String?>? wwpn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managed': ?managed,
      'name': ?name,
      'parent': ?parent,
      'parentAddr':
          ?pulumi.Input.mapOptionalInputValue<
            PoolSourceAdapterParentAddr,
            Map<String, dynamic>
          >(parentAddr, (value) => value.toMap()),
      'type': ?type,
      'wwnn': ?wwnn,
      'wwpn': ?wwpn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managed: pulumi.decodeOptionalInput(map['managed'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
      parentAddr: pulumi.decodeOptionalObjectInput(
        map['parentAddr'],
        PoolSourceAdapterParentAddr.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      wwnn: pulumi.decodeOptionalInput(map['wwnn'], pulumi.decodeString),
      wwpn: pulumi.decodeOptionalInput(map['wwpn'], pulumi.decodeString),
    );
  }
}
