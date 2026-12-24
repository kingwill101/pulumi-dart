import 'package:pulumi/pulumi.dart' as pulumi;

import 'copy_on_expiry_option_response.dart';
import 'custom_copy_option_response.dart';
import 'data_store_info_base_response.dart';
import 'immediate_copy_option_response.dart';

/// Target copy settings
class const TargetCopySettingResponse({
  /// It can be CustomCopyOption or ImmediateCopyOption.
  required final pulumi.Input<dynamic> copyAfter,

  /// Info of target datastore
  required final pulumi.Input<DataStoreInfoBaseResponse> dataStore,
}) {
  /// Typed view of [copyAfter].
  pulumi.Output<TargetCopySettingResponseCopyAfterUnion> get copyAfterValue =>
      pulumi.decodeUnionInput<TargetCopySettingResponseCopyAfterUnion>(
        copyAfter,
        TargetCopySettingResponseCopyAfterUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'copyAfter': copyAfter,
      'dataStore':
          pulumi.Input.mapInputValue<
            DataStoreInfoBaseResponse,
            Map<String, dynamic>
          >(dataStore, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      copyAfter: pulumi.decodeInput(map['copyAfter'], (value) => value),
      dataStore: pulumi.decodeObjectInput(
        map['dataStore'],
        DataStoreInfoBaseResponse.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'objectType' wire property.
sealed class TargetCopySettingResponseCopyAfterUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    TargetCopySettingResponseCopyAfterUnion item => item,
    CopyOnExpiryOptionResponse item =>
      TargetCopySettingResponseCopyAfterUnionAsCopyOnExpiryOptionResponse(item),
    CustomCopyOptionResponse item =>
      TargetCopySettingResponseCopyAfterUnionAsCustomCopyOptionResponse(item),
    ImmediateCopyOptionResponse item =>
      TargetCopySettingResponseCopyAfterUnionAsImmediateCopyOptionResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      TargetCopySettingResponseCopyAfterUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid TargetCopySettingResponseCopyAfterUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['objectType']) {
    'CopyOnExpiryOption' =>
      TargetCopySettingResponseCopyAfterUnionAsCopyOnExpiryOptionResponse(
        CopyOnExpiryOptionResponse.fromMap(map),
      ),
    'CustomCopyOption' =>
      TargetCopySettingResponseCopyAfterUnionAsCustomCopyOptionResponse(
        CustomCopyOptionResponse.fromMap(map),
      ),
    'ImmediateCopyOption' =>
      TargetCopySettingResponseCopyAfterUnionAsImmediateCopyOptionResponse(
        ImmediateCopyOptionResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown TargetCopySettingResponseCopyAfterUnion discriminator',
    ),
  };
}

final class const TargetCopySettingResponseCopyAfterUnionAsCopyOnExpiryOptionResponse(
  final CopyOnExpiryOptionResponse value,
) extends TargetCopySettingResponseCopyAfterUnion {
  @override
  Map<String, dynamic> toMap() => {
    'objectType': 'CopyOnExpiryOption',
    ...value.toMap(),
  };
}

final class const TargetCopySettingResponseCopyAfterUnionAsCustomCopyOptionResponse(
  final CustomCopyOptionResponse value,
) extends TargetCopySettingResponseCopyAfterUnion {
  @override
  Map<String, dynamic> toMap() => {
    'objectType': 'CustomCopyOption',
    ...value.toMap(),
  };
}

final class const TargetCopySettingResponseCopyAfterUnionAsImmediateCopyOptionResponse(
  final ImmediateCopyOptionResponse value,
) extends TargetCopySettingResponseCopyAfterUnion {
  @override
  Map<String, dynamic> toMap() => {
    'objectType': 'ImmediateCopyOption',
    ...value.toMap(),
  };
}
