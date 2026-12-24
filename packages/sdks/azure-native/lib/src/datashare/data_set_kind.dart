import 'package:pulumi/pulumi.dart' as pulumi;

/// Kind of data set.
enum DataSetKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBlob("Blob"),
  valueContainer("Container"),
  valueBlobFolder("BlobFolder"),
  valueAdlsGen2FileSystem("AdlsGen2FileSystem"),
  valueAdlsGen2Folder("AdlsGen2Folder"),
  valueAdlsGen2File("AdlsGen2File"),
  valueAdlsGen1Folder("AdlsGen1Folder"),
  valueAdlsGen1File("AdlsGen1File"),
  valueKustoCluster("KustoCluster"),
  valueKustoDatabase("KustoDatabase"),
  valueKustoTable("KustoTable"),
  valueSqlDBTable("SqlDBTable"),
  valueSqlDWTable("SqlDWTable"),
  valueSynapseWorkspaceSqlPoolTable("SynapseWorkspaceSqlPoolTable");

  static DataSetKind fromValue(String value) => switch (value) {
    "Blob" => .valueBlob,
    "Container" => .valueContainer,
    "BlobFolder" => .valueBlobFolder,
    "AdlsGen2FileSystem" => .valueAdlsGen2FileSystem,
    "AdlsGen2Folder" => .valueAdlsGen2Folder,
    "AdlsGen2File" => .valueAdlsGen2File,
    "AdlsGen1Folder" => .valueAdlsGen1Folder,
    "AdlsGen1File" => .valueAdlsGen1File,
    "KustoCluster" => .valueKustoCluster,
    "KustoDatabase" => .valueKustoDatabase,
    "KustoTable" => .valueKustoTable,
    "SqlDBTable" => .valueSqlDBTable,
    "SqlDWTable" => .valueSqlDWTable,
    "SynapseWorkspaceSqlPoolTable" => .valueSynapseWorkspaceSqlPoolTable,
    _ => throw ArgumentError('Unknown DataSetKind value: $value'),
  };
}
