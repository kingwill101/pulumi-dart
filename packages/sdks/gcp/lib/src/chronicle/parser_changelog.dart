// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parser_changelog_entry.dart';

class const ParserChangelog({
  /// all the changelog of a parser.
  /// Structure is documented below.
  final pulumi.Input<List<ParserChangelogEntry>?>? entries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entries':
          ?pulumi.Input.mapOptionalInputValue<
            List<ParserChangelogEntry>,
            List<Map<String, dynamic>>
          >(
            entries,
            (value) =>
                pulumi.Input.encodeList<
                  ParserChangelogEntry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entries: pulumi.decodeOptionalInput(
        map['entries'],
        (value) => pulumi.decodeObjectList(value, ParserChangelogEntry.fromMap),
      ),
    );
  }
}
