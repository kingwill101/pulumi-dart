import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_args.dart';
import 'database_state.dart';

/// Manages a Lightsail database. Use this resource to create and manage fully managed database instances with automated backups, monitoring, and maintenance in Lightsail.
///
/// &gt; **Note:** Lightsail is currently only supported in a limited number of AWS Regions, please see ["Regions and Availability Zones"](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/) for more details
///
/// ## Example Usage
///
/// ### Basic MySQL Blueprint
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.lightsail.Database("example", {
///     relationalDatabaseName: "example-database",
///     availabilityZone: "us-east-1a",
///     masterDatabaseName: "exampledb",
///     masterPassword: "examplepassword123",
///     masterUsername: "exampleuser",
///     blueprintId: "mysql_8_0",
///     bundleId: "micro_1_0",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.lightsail.Database("example",
///     relational_database_name="example-database",
///     availability_zone="us-east-1a",
///     master_database_name="exampledb",
///     master_password="examplepassword123",
///     master_username="exampleuser",
///     blueprint_id="mysql_8_0",
///     bundle_id="micro_1_0")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.LightSail.Database("example", new()
///     {
///         RelationalDatabaseName = "example-database",
///         AvailabilityZone = "us-east-1a",
///         MasterDatabaseName = "exampledb",
///         MasterPassword = "examplepassword123",
///         MasterUsername = "exampleuser",
///         BlueprintId = "mysql_8_0",
///         BundleId = "micro_1_0",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/lightsail"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := lightsail.NewDatabase(ctx, "example", &lightsail.DatabaseArgs{
/// 			RelationalDatabaseName: pulumi.String("example-database"),
/// 			AvailabilityZone:       pulumi.String("us-east-1a"),
/// 			MasterDatabaseName:     pulumi.String("exampledb"),
/// 			MasterPassword:         pulumi.String("examplepassword123"),
/// 			MasterUsername:         pulumi.String("exampleuser"),
/// 			BlueprintId:            pulumi.String("mysql_8_0"),
/// 			BundleId:               pulumi.String("micro_1_0"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		return nil
/// 	})
/// }
/// ```
/// ```hcl
/// terraform {
///   required_providers {
///     aws = {
///       source = "pulumi/aws"
///     }
///   }
/// }
///
/// resource "aws_lightsail_database" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   relational_database_name = "example-database"
///   availability_zone        = "us-east-1a"
///   master_database_name     = "exampledb"
///   master_password          = "examplepassword123"
///   master_username          = "exampleuser"
///   blueprint_id             = "mysql_8_0"
///   bundle_id                = "micro_1_0"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.lightsail.Database;
/// import com.pulumi.aws.lightsail.DatabaseArgs;
/// import java.util.ArrayList;
/// import java.util.Arrays;
/// import java.util.Map;
/// import java.io.File;
/// import java.nio.file.Files;
/// import java.nio.file.Paths;
///
/// public class App {
///     public static void main(String[] args) {
///         Pulumi.run(App::stack);
///     }
///
///     public static void stack(Context ctx) {
///         var example = new Database("example", DatabaseArgs.builder()
///             .relationalDatabaseName("example-database")
///             .availabilityZone("us-east-1a")
///             .masterDatabaseName("exampledb")
///             .masterPassword("examplepassword123")
///             .masterUsername("exampleuser")
///             .blueprintId("mysql_8_0")
///             .bundleId("micro_1_0")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:lightsail:Database
///     properties:
///       relationalDatabaseName: example-database
///       availabilityZone: us-east-1a
///       masterDatabaseName: exampledb
///       masterPassword: examplepassword123
///       masterUsername: exampleuser
///       blueprintId: mysql_8_0
///       bundleId: micro_1_0
/// ```
///
///
/// ### Basic PostgreSQL Blueprint
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.lightsail.Database("example", {
///     relationalDatabaseName: "example-database",
///     availabilityZone: "us-east-1a",
///     masterDatabaseName: "exampledb",
///     masterPassword: "examplepassword123",
///     masterUsername: "exampleuser",
///     blueprintId: "postgres_12",
///     bundleId: "micro_1_0",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.lightsail.Database("example",
///     relational_database_name="example-database",
///     availability_zone="us-east-1a",
///     master_database_name="exampledb",
///     master_password="examplepassword123",
///     master_username="exampleuser",
///     blueprint_id="postgres_12",
///     bundle_id="micro_1_0")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.LightSail.Database("example", new()
///     {
///         RelationalDatabaseName = "example-database",
///         AvailabilityZone = "us-east-1a",
///         MasterDatabaseName = "exampledb",
///         MasterPassword = "examplepassword123",
///         MasterUsername = "exampleuser",
///         BlueprintId = "postgres_12",
///         BundleId = "micro_1_0",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/lightsail"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := lightsail.NewDatabase(ctx, "example", &lightsail.DatabaseArgs{
/// 			RelationalDatabaseName: pulumi.String("example-database"),
/// 			AvailabilityZone:       pulumi.String("us-east-1a"),
/// 			MasterDatabaseName:     pulumi.String("exampledb"),
/// 			MasterPassword:         pulumi.String("examplepassword123"),
/// 			MasterUsername:         pulumi.String("exampleuser"),
/// 			BlueprintId:            pulumi.String("postgres_12"),
/// 			BundleId:               pulumi.String("micro_1_0"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		return nil
/// 	})
/// }
/// ```
/// ```hcl
/// terraform {
///   required_providers {
///     aws = {
///       source = "pulumi/aws"
///     }
///   }
/// }
///
/// resource "aws_lightsail_database" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   relational_database_name = "example-database"
///   availability_zone        = "us-east-1a"
///   master_database_name     = "exampledb"
///   master_password          = "examplepassword123"
///   master_username          = "exampleuser"
///   blueprint_id             = "postgres_12"
///   bundle_id                = "micro_1_0"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.lightsail.Database;
/// import com.pulumi.aws.lightsail.DatabaseArgs;
/// import java.util.ArrayList;
/// import java.util.Arrays;
/// import java.util.Map;
/// import java.io.File;
/// import java.nio.file.Files;
/// import java.nio.file.Paths;
///
/// public class App {
///     public static void main(String[] args) {
///         Pulumi.run(App::stack);
///     }
///
///     public static void stack(Context ctx) {
///         var example = new Database("example", DatabaseArgs.builder()
///             .relationalDatabaseName("example-database")
///             .availabilityZone("us-east-1a")
///             .masterDatabaseName("exampledb")
///             .masterPassword("examplepassword123")
///             .masterUsername("exampleuser")
///             .blueprintId("postgres_12")
///             .bundleId("micro_1_0")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:lightsail:Database
///     properties:
///       relationalDatabaseName: example-database
///       availabilityZone: us-east-1a
///       masterDatabaseName: exampledb
///       masterPassword: examplepassword123
///       masterUsername: exampleuser
///       blueprintId: postgres_12
///       bundleId: micro_1_0
/// ```
///
///
/// ### Custom Backup and Maintenance Windows
///
/// Below is an example that sets a custom backup and maintenance window. Times are specified in UTC. This example will allow daily backups to take place between 16:00 and 16:30 each day. This example also requires any maintenance tasks (anything that would cause an outage, including changing some attributes) to take place on Tuesdays between 17:00 and 17:30. An action taken against this database that would cause an outage will wait until this time window to make the requested changes.
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.lightsail.Database("example", {
///     relationalDatabaseName: "example-database",
///     availabilityZone: "us-east-1a",
///     masterDatabaseName: "exampledb",
///     masterPassword: "examplepassword123",
///     masterUsername: "exampleuser",
///     blueprintId: "postgres_12",
///     bundleId: "micro_1_0",
///     preferredBackupWindow: "16:00-16:30",
///     preferredMaintenanceWindow: "Tue:17:00-Tue:17:30",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.lightsail.Database("example",
///     relational_database_name="example-database",
///     availability_zone="us-east-1a",
///     master_database_name="exampledb",
///     master_password="examplepassword123",
///     master_username="exampleuser",
///     blueprint_id="postgres_12",
///     bundle_id="micro_1_0",
///     preferred_backup_window="16:00-16:30",
///     preferred_maintenance_window="Tue:17:00-Tue:17:30")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.LightSail.Database("example", new()
///     {
///         RelationalDatabaseName = "example-database",
///         AvailabilityZone = "us-east-1a",
///         MasterDatabaseName = "exampledb",
///         MasterPassword = "examplepassword123",
///         MasterUsername = "exampleuser",
///         BlueprintId = "postgres_12",
///         BundleId = "micro_1_0",
///         PreferredBackupWindow = "16:00-16:30",
///         PreferredMaintenanceWindow = "Tue:17:00-Tue:17:30",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/lightsail"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := lightsail.NewDatabase(ctx, "example", &lightsail.DatabaseArgs{
/// 			RelationalDatabaseName:     pulumi.String("example-database"),
/// 			AvailabilityZone:           pulumi.String("us-east-1a"),
/// 			MasterDatabaseName:         pulumi.String("exampledb"),
/// 			MasterPassword:             pulumi.String("examplepassword123"),
/// 			MasterUsername:             pulumi.String("exampleuser"),
/// 			BlueprintId:                pulumi.String("postgres_12"),
/// 			BundleId:                   pulumi.String("micro_1_0"),
/// 			PreferredBackupWindow:      pulumi.String("16:00-16:30"),
/// 			PreferredMaintenanceWindow: pulumi.String("Tue:17:00-Tue:17:30"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		return nil
/// 	})
/// }
/// ```
/// ```hcl
/// terraform {
///   required_providers {
///     aws = {
///       source = "pulumi/aws"
///     }
///   }
/// }
///
/// resource "aws_lightsail_database" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   relational_database_name     = "example-database"
///   availability_zone            = "us-east-1a"
///   master_database_name         = "exampledb"
///   master_password              = "examplepassword123"
///   master_username              = "exampleuser"
///   blueprint_id                 = "postgres_12"
///   bundle_id                    = "micro_1_0"
///   preferred_backup_window      = "16:00-16:30"
///   preferred_maintenance_window = "Tue:17:00-Tue:17:30"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.lightsail.Database;
/// import com.pulumi.aws.lightsail.DatabaseArgs;
/// import java.util.ArrayList;
/// import java.util.Arrays;
/// import java.util.Map;
/// import java.io.File;
/// import java.nio.file.Files;
/// import java.nio.file.Paths;
///
/// public class App {
///     public static void main(String[] args) {
///         Pulumi.run(App::stack);
///     }
///
///     public static void stack(Context ctx) {
///         var example = new Database("example", DatabaseArgs.builder()
///             .relationalDatabaseName("example-database")
///             .availabilityZone("us-east-1a")
///             .masterDatabaseName("exampledb")
///             .masterPassword("examplepassword123")
///             .masterUsername("exampleuser")
///             .blueprintId("postgres_12")
///             .bundleId("micro_1_0")
///             .preferredBackupWindow("16:00-16:30")
///             .preferredMaintenanceWindow("Tue:17:00-Tue:17:30")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:lightsail:Database
///     properties:
///       relationalDatabaseName: example-database
///       availabilityZone: us-east-1a
///       masterDatabaseName: exampledb
///       masterPassword: examplepassword123
///       masterUsername: exampleuser
///       blueprintId: postgres_12
///       bundleId: micro_1_0
///       preferredBackupWindow: 16:00-16:30
///       preferredMaintenanceWindow: Tue:17:00-Tue:17:30
/// ```
///
///
/// ### Final Snapshots
///
/// To enable creating a final snapshot of your database on deletion, use the `finalSnapshotName` argument to provide a name to be used for the snapshot.
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.lightsail.Database("example", {
///     relationalDatabaseName: "example-database",
///     availabilityZone: "us-east-1a",
///     masterDatabaseName: "exampledb",
///     masterPassword: "examplepassword123",
///     masterUsername: "exampleuser",
///     blueprintId: "postgres_12",
///     bundleId: "micro_1_0",
///     preferredBackupWindow: "16:00-16:30",
///     preferredMaintenanceWindow: "Tue:17:00-Tue:17:30",
///     finalSnapshotName: "example-final-snapshot",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.lightsail.Database("example",
///     relational_database_name="example-database",
///     availability_zone="us-east-1a",
///     master_database_name="exampledb",
///     master_password="examplepassword123",
///     master_username="exampleuser",
///     blueprint_id="postgres_12",
///     bundle_id="micro_1_0",
///     preferred_backup_window="16:00-16:30",
///     preferred_maintenance_window="Tue:17:00-Tue:17:30",
///     final_snapshot_name="example-final-snapshot")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.LightSail.Database("example", new()
///     {
///         RelationalDatabaseName = "example-database",
///         AvailabilityZone = "us-east-1a",
///         MasterDatabaseName = "exampledb",
///         MasterPassword = "examplepassword123",
///         MasterUsername = "exampleuser",
///         BlueprintId = "postgres_12",
///         BundleId = "micro_1_0",
///         PreferredBackupWindow = "16:00-16:30",
///         PreferredMaintenanceWindow = "Tue:17:00-Tue:17:30",
///         FinalSnapshotName = "example-final-snapshot",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/lightsail"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := lightsail.NewDatabase(ctx, "example", &lightsail.DatabaseArgs{
/// 			RelationalDatabaseName:     pulumi.String("example-database"),
/// 			AvailabilityZone:           pulumi.String("us-east-1a"),
/// 			MasterDatabaseName:         pulumi.String("exampledb"),
/// 			MasterPassword:             pulumi.String("examplepassword123"),
/// 			MasterUsername:             pulumi.String("exampleuser"),
/// 			BlueprintId:                pulumi.String("postgres_12"),
/// 			BundleId:                   pulumi.String("micro_1_0"),
/// 			PreferredBackupWindow:      pulumi.String("16:00-16:30"),
/// 			PreferredMaintenanceWindow: pulumi.String("Tue:17:00-Tue:17:30"),
/// 			FinalSnapshotName:          pulumi.String("example-final-snapshot"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		return nil
/// 	})
/// }
/// ```
/// ```hcl
/// terraform {
///   required_providers {
///     aws = {
///       source = "pulumi/aws"
///     }
///   }
/// }
///
/// resource "aws_lightsail_database" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   relational_database_name     = "example-database"
///   availability_zone            = "us-east-1a"
///   master_database_name         = "exampledb"
///   master_password              = "examplepassword123"
///   master_username              = "exampleuser"
///   blueprint_id                 = "postgres_12"
///   bundle_id                    = "micro_1_0"
///   preferred_backup_window      = "16:00-16:30"
///   preferred_maintenance_window = "Tue:17:00-Tue:17:30"
///   final_snapshot_name          = "example-final-snapshot"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.lightsail.Database;
/// import com.pulumi.aws.lightsail.DatabaseArgs;
/// import java.util.ArrayList;
/// import java.util.Arrays;
/// import java.util.Map;
/// import java.io.File;
/// import java.nio.file.Files;
/// import java.nio.file.Paths;
///
/// public class App {
///     public static void main(String[] args) {
///         Pulumi.run(App::stack);
///     }
///
///     public static void stack(Context ctx) {
///         var example = new Database("example", DatabaseArgs.builder()
///             .relationalDatabaseName("example-database")
///             .availabilityZone("us-east-1a")
///             .masterDatabaseName("exampledb")
///             .masterPassword("examplepassword123")
///             .masterUsername("exampleuser")
///             .blueprintId("postgres_12")
///             .bundleId("micro_1_0")
///             .preferredBackupWindow("16:00-16:30")
///             .preferredMaintenanceWindow("Tue:17:00-Tue:17:30")
///             .finalSnapshotName("example-final-snapshot")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:lightsail:Database
///     properties:
///       relationalDatabaseName: example-database
///       availabilityZone: us-east-1a
///       masterDatabaseName: exampledb
///       masterPassword: examplepassword123
///       masterUsername: exampleuser
///       blueprintId: postgres_12
///       bundleId: micro_1_0
///       preferredBackupWindow: 16:00-16:30
///       preferredMaintenanceWindow: Tue:17:00-Tue:17:30
///       finalSnapshotName: example-final-snapshot
/// ```
///
///
/// ### Apply Immediately
///
/// To enable applying changes immediately instead of waiting for a maintenance window, use the `applyImmediately` argument.
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.lightsail.Database("example", {
///     relationalDatabaseName: "example-database",
///     availabilityZone: "us-east-1a",
///     masterDatabaseName: "exampledb",
///     masterPassword: "examplepassword123",
///     masterUsername: "exampleuser",
///     blueprintId: "postgres_12",
///     bundleId: "micro_1_0",
///     applyImmediately: true,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.lightsail.Database("example",
///     relational_database_name="example-database",
///     availability_zone="us-east-1a",
///     master_database_name="exampledb",
///     master_password="examplepassword123",
///     master_username="exampleuser",
///     blueprint_id="postgres_12",
///     bundle_id="micro_1_0",
///     apply_immediately=True)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.LightSail.Database("example", new()
///     {
///         RelationalDatabaseName = "example-database",
///         AvailabilityZone = "us-east-1a",
///         MasterDatabaseName = "exampledb",
///         MasterPassword = "examplepassword123",
///         MasterUsername = "exampleuser",
///         BlueprintId = "postgres_12",
///         BundleId = "micro_1_0",
///         ApplyImmediately = true,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/lightsail"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := lightsail.NewDatabase(ctx, "example", &lightsail.DatabaseArgs{
/// 			RelationalDatabaseName: pulumi.String("example-database"),
/// 			AvailabilityZone:       pulumi.String("us-east-1a"),
/// 			MasterDatabaseName:     pulumi.String("exampledb"),
/// 			MasterPassword:         pulumi.String("examplepassword123"),
/// 			MasterUsername:         pulumi.String("exampleuser"),
/// 			BlueprintId:            pulumi.String("postgres_12"),
/// 			BundleId:               pulumi.String("micro_1_0"),
/// 			ApplyImmediately:       pulumi.Bool(true),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		return nil
/// 	})
/// }
/// ```
/// ```hcl
/// terraform {
///   required_providers {
///     aws = {
///       source = "pulumi/aws"
///     }
///   }
/// }
///
/// resource "aws_lightsail_database" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   relational_database_name = "example-database"
///   availability_zone        = "us-east-1a"
///   master_database_name     = "exampledb"
///   master_password          = "examplepassword123"
///   master_username          = "exampleuser"
///   blueprint_id             = "postgres_12"
///   bundle_id                = "micro_1_0"
///   apply_immediately        = true
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.lightsail.Database;
/// import com.pulumi.aws.lightsail.DatabaseArgs;
/// import java.util.ArrayList;
/// import java.util.Arrays;
/// import java.util.Map;
/// import java.io.File;
/// import java.nio.file.Files;
/// import java.nio.file.Paths;
///
/// public class App {
///     public static void main(String[] args) {
///         Pulumi.run(App::stack);
///     }
///
///     public static void stack(Context ctx) {
///         var example = new Database("example", DatabaseArgs.builder()
///             .relationalDatabaseName("example-database")
///             .availabilityZone("us-east-1a")
///             .masterDatabaseName("exampledb")
///             .masterPassword("examplepassword123")
///             .masterUsername("exampleuser")
///             .blueprintId("postgres_12")
///             .bundleId("micro_1_0")
///             .applyImmediately(true)
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:lightsail:Database
///     properties:
///       relationalDatabaseName: example-database
///       availabilityZone: us-east-1a
///       masterDatabaseName: exampledb
///       masterPassword: examplepassword123
///       masterUsername: exampleuser
///       blueprintId: postgres_12
///       bundleId: micro_1_0
///       applyImmediately: true
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import Lightsail Databases using their name. For example:
///
/// ```sh
/// $ pulumi import aws:lightsail/database:Database example example-database
/// ```
class Database extends pulumi.CustomResource {
  /// Whether to apply changes immediately. When false, applies changes during the preferred maintenance window. Some changes may cause an outage.
  late final pulumi.Output<bool> applyImmediately;

  /// ARN of the database (matches `id`).
  late final pulumi.Output<String> arn;

  /// Availability Zone in which to create your database. Use the us-east-2a case-sensitive format.
  late final pulumi.Output<String> availabilityZone;

  /// Whether to enable automated backup retention for your database. When false, disables automated backup retention for your database. Disabling backup retention deletes all automated database backups. Before disabling this, you may want to create a snapshot of your database.
  late final pulumi.Output<bool?> backupRetentionEnabled;

  /// Blueprint ID for your database. A blueprint describes the major engine version of a database. You can get a list of database blueprints IDs by using the AWS CLI command: `aws lightsail get-relational-database-blueprints`
  late final pulumi.Output<String> blueprintId;

  /// Bundle ID for your database. A bundle describes the performance specifications for your database (see list below). You can get a list of database bundle IDs by using the AWS CLI command: `aws lightsail get-relational-database-bundles`.
  late final pulumi.Output<String> bundleId;

  /// Certificate associated with the database.
  late final pulumi.Output<String> caCertificateIdentifier;

  /// Number of vCPUs for the database.
  late final pulumi.Output<int> cpuCount;

  /// Date and time when the database was created.
  late final pulumi.Output<String> createdAt;

  /// Size of the disk for the database.
  late final pulumi.Output<double> diskSize;

  /// Database software (for example, MySQL).
  late final pulumi.Output<String> engine;

  /// Database engine version (for example, 5.7.23).
  late final pulumi.Output<String> engineVersion;

  /// Name of the database snapshot created if skip final snapshot is false, which is the default value for that parameter.
  late final pulumi.Output<String?> finalSnapshotName;

  /// Name of the master database created when the Lightsail database resource is created.
  late final pulumi.Output<String> masterDatabaseName;

  /// Master endpoint FQDN for the database.
  late final pulumi.Output<String> masterEndpointAddress;

  /// Master endpoint network port for the database.
  late final pulumi.Output<int> masterEndpointPort;

  /// Password for the master user of your database. The password can include any printable ASCII character except "/", """, or "@".
  late final pulumi.Output<String> masterPassword;

  /// Master user name for your database.
  late final pulumi.Output<String> masterUsername;

  /// Daily time range during which automated backups are created for your database if automated backups are enabled. Must be in the hh24:mi-hh24:mi format. Example: `16:00-16:30`. Specified in Coordinated Universal Time (UTC).
  late final pulumi.Output<String> preferredBackupWindow;

  /// Weekly time range during which system maintenance can occur on your database. Must be in the ddd:hh24:mi-ddd:hh24:mi format. Specified in Coordinated Universal Time (UTC). Example: `Tue:17:00-Tue:17:30`
  late final pulumi.Output<String> preferredMaintenanceWindow;

  /// Whether the database is accessible to resources outside of your Lightsail account. A value of true specifies a database that is available to resources outside of your Lightsail account. A value of false specifies a database that is available only to your Lightsail resources in the same region as your database.
  late final pulumi.Output<bool?> publiclyAccessible;

  /// Amount of RAM in GB for the database.
  late final pulumi.Output<double> ramSize;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// Name to use for your Lightsail database resource. Names be unique within each AWS Region in your Lightsail account.
  ///
  /// The following arguments are optional:
  late final pulumi.Output<String> relationalDatabaseName;

  /// Secondary Availability Zone of a high availability database. The secondary database is used for failover support of a high availability database.
  late final pulumi.Output<String> secondaryAvailabilityZone;

  /// Whether a final database snapshot is created before your database is deleted. If true is specified, no database snapshot is created. If false is specified, a database snapshot is created before your database is deleted. You must specify the final relational database snapshot name parameter if the skip final snapshot parameter is false.
  late final pulumi.Output<bool?> skipFinalSnapshot;

  /// Support code for the database. Include this code in your email to support when you have questions about a database in Lightsail. This code enables our support team to look up your Lightsail information more easily.
  late final pulumi.Output<String> supportCode;

  /// Map of tags to assign to the resource. To create a key-only tag, use an empty string as the value. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// Creates a new [Database].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Database]. {@macro pulumi_lightsail_database_database_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Database(
    String name, {
    DatabaseArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:lightsail/database:Database',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
         additionalSecretOutputs: const ['masterPassword'],
       ) {
    applyImmediately = registerOutput<bool>('applyImmediately');
    arn = registerOutput<String>('arn');
    availabilityZone = registerOutput<String>('availabilityZone');
    backupRetentionEnabled = registerOutput<bool?>('backupRetentionEnabled');
    blueprintId = registerOutput<String>('blueprintId');
    bundleId = registerOutput<String>('bundleId');
    caCertificateIdentifier = registerOutput<String>('caCertificateIdentifier');
    cpuCount = registerOutput<int>('cpuCount');
    createdAt = registerOutput<String>('createdAt');
    diskSize = registerOutput<double>('diskSize');
    engine = registerOutput<String>('engine');
    engineVersion = registerOutput<String>('engineVersion');
    finalSnapshotName = registerOutput<String?>('finalSnapshotName');
    masterDatabaseName = registerOutput<String>('masterDatabaseName');
    masterEndpointAddress = registerOutput<String>('masterEndpointAddress');
    masterEndpointPort = registerOutput<int>('masterEndpointPort');
    masterPassword = registerOutput<String>('masterPassword', isSecret: true);
    masterUsername = registerOutput<String>('masterUsername');
    preferredBackupWindow = registerOutput<String>('preferredBackupWindow');
    preferredMaintenanceWindow = registerOutput<String>(
      'preferredMaintenanceWindow',
    );
    publiclyAccessible = registerOutput<bool?>('publiclyAccessible');
    ramSize = registerOutput<double>('ramSize');
    region = registerOutput<String>('region');
    relationalDatabaseName = registerOutput<String>('relationalDatabaseName');
    secondaryAvailabilityZone = registerOutput<String>(
      'secondaryAvailabilityZone',
    );
    skipFinalSnapshot = registerOutput<bool?>('skipFinalSnapshot');
    supportCode = registerOutput<String>('supportCode');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tagsAll = registerOutput<Map<String, String>>(
      'tagsAll',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }

  /// Gets an existing [Database] resource's state with the given [name] and [id].
  static Database get(
    String name,
    pulumi.Input<String> id, {
    DatabaseState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return Database._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  Database._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:lightsail/database:Database',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    applyImmediately = registerOutput<bool>('applyImmediately');
    arn = registerOutput<String>('arn');
    availabilityZone = registerOutput<String>('availabilityZone');
    backupRetentionEnabled = registerOutput<bool?>('backupRetentionEnabled');
    blueprintId = registerOutput<String>('blueprintId');
    bundleId = registerOutput<String>('bundleId');
    caCertificateIdentifier = registerOutput<String>('caCertificateIdentifier');
    cpuCount = registerOutput<int>('cpuCount');
    createdAt = registerOutput<String>('createdAt');
    diskSize = registerOutput<double>('diskSize');
    engine = registerOutput<String>('engine');
    engineVersion = registerOutput<String>('engineVersion');
    finalSnapshotName = registerOutput<String?>('finalSnapshotName');
    masterDatabaseName = registerOutput<String>('masterDatabaseName');
    masterEndpointAddress = registerOutput<String>('masterEndpointAddress');
    masterEndpointPort = registerOutput<int>('masterEndpointPort');
    masterPassword = registerOutput<String>('masterPassword', isSecret: true);
    masterUsername = registerOutput<String>('masterUsername');
    preferredBackupWindow = registerOutput<String>('preferredBackupWindow');
    preferredMaintenanceWindow = registerOutput<String>(
      'preferredMaintenanceWindow',
    );
    publiclyAccessible = registerOutput<bool?>('publiclyAccessible');
    ramSize = registerOutput<double>('ramSize');
    region = registerOutput<String>('region');
    relationalDatabaseName = registerOutput<String>('relationalDatabaseName');
    secondaryAvailabilityZone = registerOutput<String>(
      'secondaryAvailabilityZone',
    );
    skipFinalSnapshot = registerOutput<bool?>('skipFinalSnapshot');
    supportCode = registerOutput<String>('supportCode');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tagsAll = registerOutput<Map<String, String>>(
      'tagsAll',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }

  /// Creates a typed reference to an existing [Database] resource.
  Database.reference(String urn)
    : super(
        'aws:lightsail/database:Database',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        additionalSecretOutputs: const ['masterPassword'],
        isResourceReference: true,
      ) {
    applyImmediately = registerOutput<bool>('applyImmediately');
    arn = registerOutput<String>('arn');
    availabilityZone = registerOutput<String>('availabilityZone');
    backupRetentionEnabled = registerOutput<bool?>('backupRetentionEnabled');
    blueprintId = registerOutput<String>('blueprintId');
    bundleId = registerOutput<String>('bundleId');
    caCertificateIdentifier = registerOutput<String>('caCertificateIdentifier');
    cpuCount = registerOutput<int>('cpuCount');
    createdAt = registerOutput<String>('createdAt');
    diskSize = registerOutput<double>('diskSize');
    engine = registerOutput<String>('engine');
    engineVersion = registerOutput<String>('engineVersion');
    finalSnapshotName = registerOutput<String?>('finalSnapshotName');
    masterDatabaseName = registerOutput<String>('masterDatabaseName');
    masterEndpointAddress = registerOutput<String>('masterEndpointAddress');
    masterEndpointPort = registerOutput<int>('masterEndpointPort');
    masterPassword = registerOutput<String>('masterPassword', isSecret: true);
    masterUsername = registerOutput<String>('masterUsername');
    preferredBackupWindow = registerOutput<String>('preferredBackupWindow');
    preferredMaintenanceWindow = registerOutput<String>(
      'preferredMaintenanceWindow',
    );
    publiclyAccessible = registerOutput<bool?>('publiclyAccessible');
    ramSize = registerOutput<double>('ramSize');
    region = registerOutput<String>('region');
    relationalDatabaseName = registerOutput<String>('relationalDatabaseName');
    secondaryAvailabilityZone = registerOutput<String>(
      'secondaryAvailabilityZone',
    );
    skipFinalSnapshot = registerOutput<bool?>('skipFinalSnapshot');
    supportCode = registerOutput<String>('supportCode');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tagsAll = registerOutput<Map<String, String>>(
      'tagsAll',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
