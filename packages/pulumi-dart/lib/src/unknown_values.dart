import 'package:protobuf/well_known_types/google/protobuf/struct.pb.dart';

import 'constants.dart';
import 'output.dart';

/// Selects the preview sentinel from the declared output type.
String unknownSentinelForOutput(Output output) => switch (output) {
  Output<bool>() => Constants.unknownBoolValue,
  Output<num>() => Constants.unknownNumberValue,
  Output<Iterable>() => Constants.unknownArrayValue,
  Output<Map>() => Constants.unknownObjectValue,
  _ => Constants.unknownValue,
};

/// Pulumi's signature field describes the wrapper, not its payload.
bool containsUnknownWireValue(Value value) => switch (value.whichKind()) {
  .stringValue => Constants.isUnknownSentinel(value.stringValue),
  .listValue => value.listValue.values.any(containsUnknownWireValue),
  .structValue => value.structValue.fields.entries.any(
    (entry) =>
        entry.key != Constants.specialSigKey &&
        containsUnknownWireValue(entry.value),
  ),
  .nullValue || .boolValue || .numberValue || .notSet => false,
};
