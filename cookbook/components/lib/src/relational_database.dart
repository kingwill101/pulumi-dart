import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_aws/ec2.dart' as aws_ec2;
import 'package:pulumi_aws/rds.dart' as aws_rds;
import 'package:pulumi_gcp/sql.dart' as gcp_sql;

/// Stable database values consumed by application components.
abstract interface class RelationalDatabase {
  pulumi.Output<String> get databaseName;
  pulumi.Output<String> get username;
  pulumi.Output<String> get host;
  pulumi.Output<int> get port;
}

class GcpPostgresDatabase extends pulumi.ComponentResource
    implements RelationalDatabase {
  late final gcp_sql.DatabaseInstance instance;
  late final gcp_sql.Database database;
  late final gcp_sql.User user;
  @override
  late final pulumi.Output<String> databaseName;
  @override
  late final pulumi.Output<String> username;
  @override
  late final pulumi.Output<String> host;
  @override
  late final pulumi.Output<int> port;

  GcpPostgresDatabase(
    String name, {
    required pulumi.Input<String> project,
    required pulumi.Input<String> region,
    required pulumi.Input<String> databaseName,
    required pulumi.Input<String> username,
    required pulumi.Input<String> password,
    pulumi.Input<String>? network,
    pulumi.Input<String>? instanceName,
    pulumi.Input<String>? tier,
    pulumi.ComponentResourceOptions? options,
  }) : super(
         'cookbook:gcp:PostgresDatabase',
         name,
         const {},
         options ?? pulumi.ComponentResourceOptions(),
       ) {
    final ipConfiguration = gcp_sql.DatabaseInstanceSettingsIpConfiguration(
      ipv4Enabled: (network == null).output(),
      privateNetwork: network,
    ).output();
    instance = gcp_sql.DatabaseInstance(
      '$name-instance',
      args: gcp_sql.DatabaseInstanceArgs(
        project: project,
        name: instanceName ?? '$name-instance'.output(),
        databaseVersion: 'POSTGRES_15'.output(),
        region: region,
        deletionProtection: false.output(),
        settings: gcp_sql.DatabaseInstanceSettings(
          tier: tier ?? 'db-f1-micro'.output(),
          ipConfiguration: ipConfiguration,
        ).output(),
      ),
      options: pulumi.CustomResourceOptions(parent: this),
    );
    database = gcp_sql.Database(
      '$name-database',
      args: gcp_sql.DatabaseArgs(
        project: project,
        instance: instance.name,
        name: databaseName,
      ),
      options: pulumi.CustomResourceOptions(
        parent: this,
        dependsOn: [instance],
      ),
    );
    user = gcp_sql.User(
      '$name-user',
      args: gcp_sql.UserArgs(
        project: project,
        instance: instance.name,
        name: username,
        passwordWo: pulumi.secret(password),
        passwordWoVersion: 1.output(),
      ),
      options: pulumi.CustomResourceOptions(
        parent: this,
        dependsOn: [instance],
      ),
    );
    this.databaseName = database.name;
    this.username = username.output();
    host = '127.0.0.1'.output();
    port = 5432.output();
    registerOutputs({
      'databaseName': this.databaseName,
      'username': this.username,
      'host': host,
      'port': port,
    });
  }
}

class AwsPostgresDatabase extends pulumi.ComponentResource
    implements RelationalDatabase {
  late final aws_rds.Instance resource;
  late final pulumi.Output<String> securityGroupId;
  @override
  late final pulumi.Output<String> databaseName;
  @override
  late final pulumi.Output<String> username;
  @override
  late final pulumi.Output<String> host;
  @override
  late final pulumi.Output<int> port;

  AwsPostgresDatabase(
    String name, {
    required pulumi.Input<String> region,
    required pulumi.Input<String> databaseName,
    required pulumi.Input<String> username,
    required pulumi.Input<String> password,
    pulumi.Input<String>? instanceClass,
    pulumi.Input<Map<String, String>>? tags,
    pulumi.ComponentResourceOptions? options,
  }) : super(
         'cookbook:aws:PostgresDatabase',
         name,
         const {},
         options ?? pulumi.ComponentResourceOptions(),
       ) {
    final vpc = aws_ec2.getVpcOutput(
      aws_ec2.GetVpcArgs(default_: pulumi.Input.output<bool>(true)),
    );
    final vpcId = vpc.apply<String>((value) => value.id ?? '');
    final securityGroup = aws_ec2.SecurityGroup(
      '$name-security-group',
      args: aws_ec2.SecurityGroupArgs(
        name: pulumi.Input.output<String>('$name-database'),
        description: pulumi.Input.output<String>(
          'PostgreSQL access for the Lunch Concierge database',
        ),
        vpcId: vpcId,
        region: region,
        egress: pulumi.Input.output<List<aws_ec2.SecurityGroupEgress>>([
          aws_ec2.SecurityGroupEgress(
            protocol: pulumi.Input.output<String>('-1'),
            fromPort: pulumi.Input.output<int>(0),
            toPort: pulumi.Input.output<int>(0),
            cidrBlocks: pulumi.Input.output<List<String>>(['0.0.0.0/0']),
          ),
        ]),
        tags: tags,
      ),
      options: pulumi.CustomResourceOptions(parent: this),
    );
    securityGroupId = securityGroup.id;
    resource = aws_rds.Instance(
      '$name-instance',
      args: aws_rds.InstanceArgs(
        region: region,
        identifier: name.output(),
        engine: 'postgres'.output(),
        engineVersion: '15'.output(),
        instanceClass: instanceClass ?? 'db.t4g.micro'.output(),
        allocatedStorage: 20.output(),
        storageType: 'gp3'.output(),
        dbName: databaseName,
        username: username,
        passwordWo: pulumi.secret(password),
        passwordWoVersion: 1.output(),
        port: 5432.output(),
        vpcSecurityGroupIds: securityGroup.id.apply<List<String>>((id) => [id]),
        publiclyAccessible: true.output(),
        skipFinalSnapshot: true.output(),
        deletionProtection: false.output(),
        tags: tags,
      ),
      options: pulumi.CustomResourceOptions(
        parent: this,
        dependsOn: [securityGroup],
      ),
    );
    this.databaseName = resource.dbName;
    this.username = resource.username;
    host = resource.address;
    port = resource.port;
    registerOutputs({
      'databaseName': this.databaseName,
      'username': this.username,
      'host': host,
      'port': port,
      'securityGroupId': securityGroupId,
    });
  }
}
