import 'package:pulumi/pulumi.dart' as pulumi;

import 'copy_on_expiry_option.dart';
import 'custom_copy_option.dart';
import 'data_store_info_base.dart';
import 'immediate_copy_option.dart';

/// Target copy settings
class const TargetCopySetting({
  /// It can be CustomCopyOption or ImmediateCopyOption.
  required final pulumi.Input<dynamic> copyAfter,

  /// Info of target datastore
  required final pulumi.Input<DataStoreInfoBase> dataStore,
}) {
  /// Typed view of [copyAfter].
  pulumi.Output<TargetCopySettingCopyAfterUnion> get copyAfterValue =>
      pulumi.decodeUnionInput<TargetCopySettingCopyAfterUnion>(
        copyAfter,
        TargetCopySettingCopyAfterUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'copyAfter': copyAfter,
      'dataStore':
          pulumi.Input.mapInputValue<DataStoreInfoBase, Map<String, dynamic>>(
            dataStore,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      copyAfter: pulumi.decodeInput(map['copyAfter'], (value) => value),
      dataStore: pulumi.decodeObjectInput(
        map['dataStore'],
        DataStoreInfoBase.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'objectType' wire property.
sealed class TargetCopySettingCopyAfterUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    TargetCopySettingCopyAfterUnion item => item,
    CopyOnExpiryOption item =>
      TargetCopySettingCopyAfterUnionAsCopyOnExpiryOption(item),
    CustomCopyOption item => TargetCopySettingCopyAfterUnionAsCustomCopyOption(
      item,
    ),
    ImmediateCopyOption item =>
      TargetCopySettingCopyAfterUnionAsImmediateCopyOption(item),
    Map map => pulumi.decodeObject(
      map,
      TargetCopySettingCopyAfterUnion.fromMap,
    ),
    _ => throw FormatException('Invalid TargetCopySettingCopyAfterUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['objectType']) {
    'CopyOnExpiryOption' => TargetCopySettingCopyAfterUnionAsCopyOnExpiryOption(
      CopyOnExpiryOption.fromMap(map),
    ),
    'CustomCopyOption' => TargetCopySettingCopyAfterUnionAsCustomCopyOption(
      CustomCopyOption.fromMap(map),
    ),
    'ImmediateCopyOption' =>
      TargetCopySettingCopyAfterUnionAsImmediateCopyOption(
        ImmediateCopyOption.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown TargetCopySettingCopyAfterUnion discriminator',
    ),
  };
}

final class const TargetCopySettingCopyAfterUnionAsCopyOnExpiryOption(
  final CopyOnExpiryOption value,
) extends TargetCopySettingCopyAfterUnion {
  @override
  Map<String, dynamic> toMap() => {
    'objectType': 'CopyOnExpiryOption',
    ...value.toMap(),
  };
}

final class const TargetCopySettingCopyAfterUnionAsCustomCopyOption(
  final CustomCopyOption value,
) extends TargetCopySettingCopyAfterUnion {
  @override
  Map<String, dynamic> toMap() => {
    'objectType': 'CustomCopyOption',
    ...value.toMap(),
  };
}

final class const TargetCopySettingCopyAfterUnionAsImmediateCopyOption(
  final ImmediateCopyOption value,
) extends TargetCopySettingCopyAfterUnion {
  @override
  Map<String, dynamic> toMap() => {
    'objectType': 'ImmediateCopyOption',
    ...value.toMap(),
  };
}
