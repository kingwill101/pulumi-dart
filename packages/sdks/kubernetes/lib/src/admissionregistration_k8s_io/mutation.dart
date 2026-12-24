// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'apply_configuration.dart';
import 'jsonpatch.dart';

/// Mutation specifies the CEL expression which is used to apply the Mutation.
class const Mutation({
  /// applyConfiguration defines the desired configuration values of an object. The configuration is applied to the admission object using [structured merge diff](https://github.com/kubernetes-sigs/structured-merge-diff). A CEL expression is used to create apply configuration.
  final pulumi.Input<ApplyConfiguration?>? applyConfiguration,

  /// jsonPatch defines a [JSON patch](https://jsonpatch.com/) operation to perform a mutation to the object. A CEL expression is used to create the JSON patch.
  final pulumi.Input<JSONPatch?>? jsonPatch,

  /// patchType indicates the patch strategy used. Allowed values are "ApplyConfiguration" and "JSONPatch". Required.
  required final pulumi.Input<String> patchType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applyConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplyConfiguration,
            Map<String, dynamic>
          >(applyConfiguration, (value) => value.toMap()),
      'jsonPatch':
          ?pulumi.Input.mapOptionalInputValue<JSONPatch, Map<String, dynamic>>(
            jsonPatch,
            (value) => value.toMap(),
          ),
      'patchType': patchType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applyConfiguration: pulumi.decodeOptionalObjectInput(
        map['applyConfiguration'],
        ApplyConfiguration.fromMap,
      ),
      jsonPatch: pulumi.decodeOptionalObjectInput(
        map['jsonPatch'],
        JSONPatch.fromMap,
      ),
      patchType: pulumi.decodeInput(map['patchType'], pulumi.decodeString),
    );
  }
}
