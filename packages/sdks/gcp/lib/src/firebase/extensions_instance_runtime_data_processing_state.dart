// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ExtensionsInstanceRuntimeDataProcessingState({
  /// Details about the processing. e.g. This could include the type of
  /// processing in progress or it could list errors or failures.
  /// This information will be shown in the console on the detail page
  /// for the extension instance.
  final pulumi.Input<String?>? detailMessage,

  /// The processing state of the extension instance.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'detailMessage': ?detailMessage, 'state': ?state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      detailMessage: pulumi.decodeOptionalInput(
        map['detailMessage'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
