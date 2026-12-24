// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDataSetDataSetUsageConfiguration({
  required final pulumi.Input<bool> disableUseAsDirectQuerySource,
  required final pulumi.Input<bool> disableUseAsImportedSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableUseAsDirectQuerySource': disableUseAsDirectQuerySource,
      'disableUseAsImportedSource': disableUseAsImportedSource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableUseAsDirectQuerySource: pulumi.decodeInput(
        map['disableUseAsDirectQuerySource'],
        pulumi.decodeBool,
      ),
      disableUseAsImportedSource: pulumi.decodeInput(
        map['disableUseAsImportedSource'],
        pulumi.decodeBool,
      ),
    );
  }
}
