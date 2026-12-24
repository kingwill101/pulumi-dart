// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StreamInputEventHubV2Serialization({
  /// The encoding of the incoming data in the case of input and the encoding of outgoing data in the case of output. It currently can only be set to `UTF8`.
  ///
  /// &gt; **Note:** This is required when `type` is set to `Csv` or `Json`.
  final pulumi.Input<String?>? encoding,

  /// The delimiter that will be used to separate comma-separated value (CSV) records. Possible values are ` ` (space), `,` (comma), `	` (tab), `|` (pipe) and `;`.
  ///
  /// &gt; **Note:** This is required when `type` is set to `Csv`.
  final pulumi.Input<String?>? fieldDelimiter,

  /// The serialization format used for incoming data streams. Possible values are `Avro`, `Csv` and `Json`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encoding': ?encoding,
      'fieldDelimiter': ?fieldDelimiter,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encoding: pulumi.decodeOptionalInput(
        map['encoding'],
        pulumi.decodeString,
      ),
      fieldDelimiter: pulumi.decodeOptionalInput(
        map['fieldDelimiter'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
