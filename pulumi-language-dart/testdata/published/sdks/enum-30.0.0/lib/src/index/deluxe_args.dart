import 'package:pulumi/pulumi.dart' as pulumi;

import 'holder.dart';
import 'int_enum.dart';
import 'number_enum.dart';
import 'string_enum.dart';
import 'wordy_enum.dart';

/// {@template pulumi_index_deluxe_args_doc}
/// The set of arguments for Deluxe.
/// {@endtemplate}
/// {@macro pulumi_index_deluxe_args_doc}
class const DeluxeArgs({
  final pulumi.Input<List<StringEnum>?>? arrayOfEnum,
  final pulumi.Input<Holder?>? holder,
  final pulumi.Input<Map<String, IntEnum>?>? mapOfEnum,
  final pulumi.Input<NumberEnum?>? numberEnum,
  final pulumi.Input<dynamic>? unionEnum,
  final pulumi.Input<WordyEnum?>? wordyEnum,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arrayOfEnum':
          ?pulumi.Input.mapOptionalInputValue<List<StringEnum>, List<String>>(
            arrayOfEnum,
            (value) => pulumi.Input.encodeList<StringEnum, String>(
              value,
              (value) => value.wireValue,
            ),
          ),
      'holder':
          ?pulumi.Input.mapOptionalInputValue<Holder, Map<String, dynamic>>(
            holder,
            (value) => value.toMap(),
          ),
      'mapOfEnum':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, IntEnum>,
            Map<String, int>
          >(
            mapOfEnum,
            (value) => pulumi.Input.encodeMapValues<IntEnum, int>(
              value,
              (value) => value.wireValue,
            ),
          ),
      'numberEnum': ?pulumi.Input.mapOptionalInputValue<NumberEnum, double>(
        numberEnum,
        (value) => value.wireValue,
      ),
      'unionEnum': ?unionEnum,
      'wordyEnum': ?pulumi.Input.mapOptionalInputValue<WordyEnum, String>(
        wordyEnum,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arrayOfEnum: pulumi.decodeOptionalInput(
        map['arrayOfEnum'],
        (value) => pulumi.decodeEnumList(value, StringEnum.fromValue),
      ),
      holder: pulumi.decodeOptionalObjectInput(map['holder'], Holder.fromMap),
      mapOfEnum: pulumi.decodeOptionalInput(
        map['mapOfEnum'],
        (value) => pulumi.decodeEnumMap(value, IntEnum.fromValue),
      ),
      numberEnum: pulumi.decodeEnumOptionalInput(
        map['numberEnum'],
        NumberEnum.fromValue,
      ),
      unionEnum: pulumi.decodeOptionalInput(map['unionEnum'], (value) => value),
      wordyEnum: pulumi.decodeEnumOptionalInput(
        map['wordyEnum'],
        WordyEnum.fromValue,
      ),
    );
  }
}
