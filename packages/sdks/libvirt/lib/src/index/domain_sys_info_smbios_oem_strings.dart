// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainSysInfoSmbiosOemStrings({
  /// Defines individual entries for the OEM strings in the SMBIOS configuration.
  final pulumi.Input<List<String>?>? entries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'entries': ?entries};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entries: pulumi.decodeOptionalInput(
        map['entries'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
