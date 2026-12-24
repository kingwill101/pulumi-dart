// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_image_version_hook_microvm_hook.dart';
import 'get_image_version_hook_microvm_image_hook.dart';

class const GetImageVersionHook({
  /// Lifecycle hooks for MicroVM events. See `microvmHooks` below.
  required final pulumi.Input<List<GetImageVersionHookMicrovmHook>>
  microvmHooks,

  /// Hooks for MicroVM image build events. See `microvmImageHooks` below.
  required final pulumi.Input<List<GetImageVersionHookMicrovmImageHook>>
  microvmImageHooks,

  /// Port number on which the hooks listener runs.
  required final pulumi.Input<int> port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'microvmHooks':
          pulumi.Input.mapInputValue<
            List<GetImageVersionHookMicrovmHook>,
            List<Map<String, dynamic>>
          >(
            microvmHooks,
            (value) =>
                pulumi.Input.encodeList<
                  GetImageVersionHookMicrovmHook,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'microvmImageHooks':
          pulumi.Input.mapInputValue<
            List<GetImageVersionHookMicrovmImageHook>,
            List<Map<String, dynamic>>
          >(
            microvmImageHooks,
            (value) =>
                pulumi.Input.encodeList<
                  GetImageVersionHookMicrovmImageHook,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'port': port,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      microvmHooks: pulumi.decodeInput(
        map['microvmHooks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetImageVersionHookMicrovmHook.fromMap,
        ),
      ),
      microvmImageHooks: pulumi.decodeInput(
        map['microvmImageHooks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetImageVersionHookMicrovmImageHook.fromMap,
        ),
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
    );
  }
}
