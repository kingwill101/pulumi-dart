// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'b2_bpartner_content.dart';

/// The integration account partner content.
class const PartnerContent({
  /// The B2B partner content.
  final pulumi.Input<B2BPartnerContent?>? b2b,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'b2b':
          ?pulumi.Input.mapOptionalInputValue<
            B2BPartnerContent,
            Map<String, dynamic>
          >(b2b, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      b2b: pulumi.decodeOptionalObjectInput(
        map['b2b'],
        B2BPartnerContent.fromMap,
      ),
    );
  }
}
