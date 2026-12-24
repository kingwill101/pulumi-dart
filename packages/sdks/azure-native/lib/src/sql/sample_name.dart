import 'package:pulumi/pulumi.dart' as pulumi;

/// The name of the sample schema to apply when creating this database.
enum SampleName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAdventureWorksLT("AdventureWorksLT"),
  valueWideWorldImportersStd("WideWorldImportersStd"),
  valueWideWorldImportersFull("WideWorldImportersFull");

  static SampleName fromValue(String value) => switch (value) {
    "AdventureWorksLT" => .valueAdventureWorksLT,
    "WideWorldImportersStd" => .valueWideWorldImportersStd,
    "WideWorldImportersFull" => .valueWideWorldImportersFull,
    _ => throw ArgumentError('Unknown SampleName value: $value'),
  };
}
