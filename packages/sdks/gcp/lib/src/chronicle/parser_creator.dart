// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ParserCreator({
  /// (Output)
  /// The name of the author, who created this parser.
  final pulumi.Input<String?>? author,

  /// (Output)
  /// The customer who created it, This can represent the partner as well.
  /// In case of prebuilt parser this will be empty.
  final pulumi.Input<String?>? customer,

  /// (Output)
  /// The source of the parser.
  /// Possible values:
  /// GOOGLE
  /// CUSTOM_GOOGLE_OVERRIDE
  /// PARTNER
  /// CUSTOMER
  final pulumi.Input<String?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'author': ?author,
      'customer': ?customer,
      'source': ?source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      author: pulumi.decodeOptionalInput(map['author'], pulumi.decodeString),
      customer: pulumi.decodeOptionalInput(
        map['customer'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
    );
  }
}
