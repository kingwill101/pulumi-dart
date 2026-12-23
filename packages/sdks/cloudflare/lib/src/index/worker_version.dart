import 'package:pulumi/pulumi.dart' as pulumi;
import 'worker_version_annotations.dart';
import 'worker_version_args.dart';
import 'worker_version_assets.dart';
import 'worker_version_binding.dart';
import 'worker_version_cache_options.dart';
import 'worker_version_container.dart';
import 'worker_version_exports.dart';
import 'worker_version_exports_reconciliation.dart';
import 'worker_version_limits.dart';
import 'worker_version_migrations.dart';
import 'worker_version_module.dart';
import 'worker_version_package_dependency.dart';
import 'worker_version_placement.dart';
import 'worker_version_state.dart';

/// Accepted Permissions
///
/// - `Individual Workers Admin`
/// - `Individual Workers Content Read-Only`
/// - `Individual Workers Editor`
/// - `Workers Admin`
/// - `Workers Content Read-Only`
/// - `Workers Editor`
/// - `Workers Scripts Read`
/// - `Workers Scripts Write`
/// - `Workers Tail Read`
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as cloudflare from "@pulumi/cloudflare";
///
/// const exampleWorkerVersion = new cloudflare.WorkerVersion("example_worker_version", {
///     accountId: "023e105f4ecef8ad9ca31a8372d0c353",
///     workerId: "worker_id",
///     annotations: {
///         workersMessage: "Fixed bug.",
///         workersTag: "v1.0.1",
///     },
///     assets: {
///         config: {
///             basePath: "/docs/",
///             htmlHandling: "auto-trailing-slash",
///             notFoundHandling: "404-page",
///             runWorkerFirst: [],
///         },
///         jwt: "jwt",
///     },
///     bindings: [{
///         name: "MY_ENV_VAR",
///         text: "my_data",
///         type: "plain_text",
///     }],
///     cacheOptions: {
///         enabled: true,
///         crossVersionCache: true,
///     },
///     compatibilityDate: "2021-01-01T00:00:00Z",
///     compatibilityFlags: ["nodejs_compat"],
///     containers: [{
///         className: "MyDurableObject",
///     }],
///     exports: {
///         Admin: {
///             type: "worker",
///             cache: {
///                 enabled: true,
///             },
///             state: "created",
///         },
///         Counter: {
///             storage: "sqlite",
///             type: "durable-object",
///             container: "my-container",
///             state: "created",
///         },
///         OldCounter: {
///             renamedTo: "Counter",
///             state: "renamed",
///             type: "durable-object",
///         },
///         "default": {
///             type: "worker",
///             cache: {
///                 enabled: false,
///             },
///             state: "created",
///         },
///     },
///     limits: {
///         cpuMs: 50,
///         subrequests: 1000,
///     },
///     mainModule: "index.js",
///     migrations: {
///         deletedClasses: ["string"],
///         newClasses: ["string"],
///         newSqliteClasses: ["string"],
///         newTag: "v2",
///         oldTag: "v1",
///         renamedClasses: [{
///             from: "from",
///             to: "to",
///         }],
///         transferredClasses: [{
///             from: "from",
///             fromScript: "from_script",
///             to: "to",
///         }],
///     },
///     modules: [{
///         contentBase64: "ZXhwb3J0IGRlZmF1bHQgewogIGFzeW5jIGZldGNoKHJlcXVlc3QsIGVudiwgY3R4KSB7CiAgICByZXR1cm4gbmV3IFJlc3BvbnNlKCdIZWxsbyBXb3JsZCEnKQogIH0KfQ==",
///         contentType: "application/javascript+module",
///         name: "index.js",
///     }],
///     packageDependencies: [{
///         installedVersion: "4.17.22",
///         name: "lodash",
///         packageJsonVersion: "^4.17.21",
///     }],
///     placement: {
///         mode: "smart",
///     },
///     usageModel: "standard",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_cloudflare as cloudflare
///
/// example_worker_version = cloudflare.WorkerVersion("example_worker_version",
///     account_id="023e105f4ecef8ad9ca31a8372d0c353",
///     worker_id="worker_id",
///     annotations={
///         "workers_message": "Fixed bug.",
///         "workers_tag": "v1.0.1",
///     },
///     assets={
///         "config": {
///             "base_path": "/docs/",
///             "html_handling": "auto-trailing-slash",
///             "not_found_handling": "404-page",
///             "run_worker_first": [],
///         },
///         "jwt": "jwt",
///     },
///     bindings=[{
///         "name": "MY_ENV_VAR",
///         "text": "my_data",
///         "type": "plain_text",
///     }],
///     cache_options={
///         "enabled": True,
///         "cross_version_cache": True,
///     },
///     compatibility_date="2021-01-01T00:00:00Z",
///     compatibility_flags=["nodejs_compat"],
///     containers=[{
///         "class_name": "MyDurableObject",
///     }],
///     exports={
///         "Admin": {
///             "type": "worker",
///             "cache": {
///                 "enabled": True,
///             },
///             "state": "created",
///         },
///         "Counter": {
///             "storage": "sqlite",
///             "type": "durable-object",
///             "container": "my-container",
///             "state": "created",
///         },
///         "OldCounter": {
///             "renamed_to": "Counter",
///             "state": "renamed",
///             "type": "durable-object",
///         },
///         "default": {
///             "type": "worker",
///             "cache": {
///                 "enabled": False,
///             },
///             "state": "created",
///         },
///     },
///     limits={
///         "cpu_ms": 50,
///         "subrequests": 1000,
///     },
///     main_module="index.js",
///     migrations={
///         "deleted_classes": ["string"],
///         "new_classes": ["string"],
///         "new_sqlite_classes": ["string"],
///         "new_tag": "v2",
///         "old_tag": "v1",
///         "renamed_classes": [{
///             "from_": "from",
///             "to": "to",
///         }],
///         "transferred_classes": [{
///             "from_": "from",
///             "from_script": "from_script",
///             "to": "to",
///         }],
///     },
///     modules=[{
///         "content_base64": "ZXhwb3J0IGRlZmF1bHQgewogIGFzeW5jIGZldGNoKHJlcXVlc3QsIGVudiwgY3R4KSB7CiAgICByZXR1cm4gbmV3IFJlc3BvbnNlKCdIZWxsbyBXb3JsZCEnKQogIH0KfQ==",
///         "content_type": "application/javascript+module",
///         "name": "index.js",
///     }],
///     package_dependencies=[{
///         "installed_version": "4.17.22",
///         "name": "lodash",
///         "package_json_version": "^4.17.21",
///     }],
///     placement={
///         "mode": "smart",
///     },
///     usage_model="standard")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Cloudflare = Pulumi.Cloudflare;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var exampleWorkerVersion = new Cloudflare.WorkerVersion("example_worker_version", new()
///     {
///         AccountId = "023e105f4ecef8ad9ca31a8372d0c353",
///         WorkerId = "worker_id",
///         Annotations = new Cloudflare.Inputs.WorkerVersionAnnotationsArgs
///         {
///             WorkersMessage = "Fixed bug.",
///             WorkersTag = "v1.0.1",
///         },
///         Assets = new Cloudflare.Inputs.WorkerVersionAssetsArgs
///         {
///             Config = new Cloudflare.Inputs.WorkerVersionAssetsConfigArgs
///             {
///                 BasePath = "/docs/",
///                 HtmlHandling = "auto-trailing-slash",
///                 NotFoundHandling = "404-page",
///                 RunWorkerFirst = new() { },
///             },
///             Jwt = "jwt",
///         },
///         Bindings = new[]
///         {
///             new Cloudflare.Inputs.WorkerVersionBindingArgs
///             {
///                 Name = "MY_ENV_VAR",
///                 Text = "my_data",
///                 Type = "plain_text",
///             },
///         },
///         CacheOptions = new Cloudflare.Inputs.WorkerVersionCacheOptionsArgs
///         {
///             Enabled = true,
///             CrossVersionCache = true,
///         },
///         CompatibilityDate = "2021-01-01T00:00:00Z",
///         CompatibilityFlags = new[]
///         {
///             "nodejs_compat",
///         },
///         Containers = new[]
///         {
///             new Cloudflare.Inputs.WorkerVersionContainerArgs
///             {
///                 ClassName = "MyDurableObject",
///             },
///         },
///         Exports =
///         {
///             { "Admin", new Cloudflare.Inputs.WorkerVersionExportsArgs
///             {
///                 Type = "worker",
///                 Cache = new Cloudflare.Inputs.WorkerVersionExportsCacheArgs
///                 {
///                     Enabled = true,
///                 },
///                 State = "created",
///             } },
///             { "Counter", new Cloudflare.Inputs.WorkerVersionExportsArgs
///             {
///                 Storage = "sqlite",
///                 Type = "durable-object",
///                 Container = "my-container",
///                 State = "created",
///             } },
///             { "OldCounter", new Cloudflare.Inputs.WorkerVersionExportsArgs
///             {
///                 RenamedTo = "Counter",
///                 State = "renamed",
///                 Type = "durable-object",
///             } },
///             { "default", new Cloudflare.Inputs.WorkerVersionExportsArgs
///             {
///                 Type = "worker",
///                 Cache = new Cloudflare.Inputs.WorkerVersionExportsCacheArgs
///                 {
///                     Enabled = false,
///                 },
///                 State = "created",
///             } },
///         },
///         Limits = new Cloudflare.Inputs.WorkerVersionLimitsArgs
///         {
///             CpuMs = 50,
///             Subrequests = 1000,
///         },
///         MainModule = "index.js",
///         Migrations = new Cloudflare.Inputs.WorkerVersionMigrationsArgs
///         {
///             DeletedClasses = new[]
///             {
///                 "string",
///             },
///             NewClasses = new[]
///             {
///                 "string",
///             },
///             NewSqliteClasses = new[]
///             {
///                 "string",
///             },
///             NewTag = "v2",
///             OldTag = "v1",
///             RenamedClasses = new[]
///             {
///                 new Cloudflare.Inputs.WorkerVersionMigrationsRenamedClassArgs
///                 {
///                     From = "from",
///                     To = "to",
///                 },
///             },
///             TransferredClasses = new[]
///             {
///                 new Cloudflare.Inputs.WorkerVersionMigrationsTransferredClassArgs
///                 {
///                     From = "from",
///                     FromScript = "from_script",
///                     To = "to",
///                 },
///             },
///         },
///         Modules = new[]
///         {
///             new Cloudflare.Inputs.WorkerVersionModuleArgs
///             {
///                 ContentBase64 = "ZXhwb3J0IGRlZmF1bHQgewogIGFzeW5jIGZldGNoKHJlcXVlc3QsIGVudiwgY3R4KSB7CiAgICByZXR1cm4gbmV3IFJlc3BvbnNlKCdIZWxsbyBXb3JsZCEnKQogIH0KfQ==",
///                 ContentType = "application/javascript+module",
///                 Name = "index.js",
///             },
///         },
///         PackageDependencies = new[]
///         {
///             new Cloudflare.Inputs.WorkerVersionPackageDependencyArgs
///             {
///                 InstalledVersion = "4.17.22",
///                 Name = "lodash",
///                 PackageJsonVersion = "^4.17.21",
///             },
///         },
///         Placement = new Cloudflare.Inputs.WorkerVersionPlacementArgs
///         {
///             Mode = "smart",
///         },
///         UsageModel = "standard",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-cloudflare/sdk/v6/go/cloudflare"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := cloudflare.NewWorkerVersion(ctx, "example_worker_version", &cloudflare.WorkerVersionArgs{
/// 			AccountId: pulumi.String("023e105f4ecef8ad9ca31a8372d0c353"),
/// 			WorkerId:  pulumi.String("worker_id"),
/// 			Annotations: &cloudflare.WorkerVersionAnnotationsArgs{
/// 				WorkersMessage: pulumi.String("Fixed bug."),
/// 				WorkersTag:     pulumi.String("v1.0.1"),
/// 			},
/// 			Assets: &cloudflare.WorkerVersionAssetsArgs{
/// 				Config: &cloudflare.WorkerVersionAssetsConfigArgs{
/// 					BasePath:         pulumi.String("/docs/"),
/// 					HtmlHandling:     pulumi.String("auto-trailing-slash"),
/// 					NotFoundHandling: pulumi.String("404-page"),
/// 					RunWorkerFirst:   pulumi.Any{},
/// 				},
/// 				Jwt: pulumi.String("jwt"),
/// 			},
/// 			Bindings: cloudflare.WorkerVersionBindingArray{
/// 				&cloudflare.WorkerVersionBindingArgs{
/// 					Name: pulumi.String("MY_ENV_VAR"),
/// 					Text: pulumi.String("my_data"),
/// 					Type: pulumi.String("plain_text"),
/// 				},
/// 			},
/// 			CacheOptions: &cloudflare.WorkerVersionCacheOptionsArgs{
/// 				Enabled:           pulumi.Bool(true),
/// 				CrossVersionCache: pulumi.Bool(true),
/// 			},
/// 			CompatibilityDate: pulumi.String("2021-01-01T00:00:00Z"),
/// 			CompatibilityFlags: pulumi.StringArray{
/// 				pulumi.String("nodejs_compat"),
/// 			},
/// 			Containers: cloudflare.WorkerVersionContainerArray{
/// 				&cloudflare.WorkerVersionContainerArgs{
/// 					ClassName: pulumi.String("MyDurableObject"),
/// 				},
/// 			},
/// 			Exports: cloudflare.WorkerVersionExportsMap{
/// 				"Admin": &cloudflare.WorkerVersionExportsArgs{
/// 					Type: pulumi.String("worker"),
/// 					Cache: &cloudflare.WorkerVersionExportsCacheArgs{
/// 						Enabled: pulumi.Bool(true),
/// 					},
/// 					State: pulumi.String("created"),
/// 				},
/// 				"Counter": &cloudflare.WorkerVersionExportsArgs{
/// 					Storage:   pulumi.String("sqlite"),
/// 					Type:      pulumi.String("durable-object"),
/// 					Container: pulumi.String("my-container"),
/// 					State:     pulumi.String("created"),
/// 				},
/// 				"OldCounter": &cloudflare.WorkerVersionExportsArgs{
/// 					RenamedTo: pulumi.String("Counter"),
/// 					State:     pulumi.String("renamed"),
/// 					Type:      pulumi.String("durable-object"),
/// 				},
/// 				"default": &cloudflare.WorkerVersionExportsArgs{
/// 					Type: pulumi.String("worker"),
/// 					Cache: &cloudflare.WorkerVersionExportsCacheArgs{
/// 						Enabled: pulumi.Bool(false),
/// 					},
/// 					State: pulumi.String("created"),
/// 				},
/// 			},
/// 			Limits: &cloudflare.WorkerVersionLimitsArgs{
/// 				CpuMs:       pulumi.Int(50),
/// 				Subrequests: pulumi.Int(1000),
/// 			},
/// 			MainModule: pulumi.String("index.js"),
/// 			Migrations: &cloudflare.WorkerVersionMigrationsArgs{
/// 				DeletedClasses: pulumi.StringArray{
/// 					pulumi.String("string"),
/// 				},
/// 				NewClasses: pulumi.StringArray{
/// 					pulumi.String("string"),
/// 				},
/// 				NewSqliteClasses: pulumi.StringArray{
/// 					pulumi.String("string"),
/// 				},
/// 				NewTag: pulumi.String("v2"),
/// 				OldTag: pulumi.String("v1"),
/// 				RenamedClasses: cloudflare.WorkerVersionMigrationsRenamedClassArray{
/// 					&cloudflare.WorkerVersionMigrationsRenamedClassArgs{
/// 						From: pulumi.String("from"),
/// 						To:   pulumi.String("to"),
/// 					},
/// 				},
/// 				TransferredClasses: cloudflare.WorkerVersionMigrationsTransferredClassArray{
/// 					&cloudflare.WorkerVersionMigrationsTransferredClassArgs{
/// 						From:       pulumi.String("from"),
/// 						FromScript: pulumi.String("from_script"),
/// 						To:         pulumi.String("to"),
/// 					},
/// 				},
/// 			},
/// 			Modules: cloudflare.WorkerVersionModuleArray{
/// 				&cloudflare.WorkerVersionModuleArgs{
/// 					ContentBase64: pulumi.String("ZXhwb3J0IGRlZmF1bHQgewogIGFzeW5jIGZldGNoKHJlcXVlc3QsIGVudiwgY3R4KSB7CiAgICByZXR1cm4gbmV3IFJlc3BvbnNlKCdIZWxsbyBXb3JsZCEnKQogIH0KfQ=="),
/// 					ContentType:   pulumi.String("application/javascript+module"),
/// 					Name:          pulumi.String("index.js"),
/// 				},
/// 			},
/// 			PackageDependencies: cloudflare.WorkerVersionPackageDependencyArray{
/// 				&cloudflare.WorkerVersionPackageDependencyArgs{
/// 					InstalledVersion:   pulumi.String("4.17.22"),
/// 					Name:               pulumi.String("lodash"),
/// 					PackageJsonVersion: pulumi.String("^4.17.21"),
/// 				},
/// 			},
/// 			Placement: &cloudflare.WorkerVersionPlacementArgs{
/// 				Mode: pulumi.String("smart"),
/// 			},
/// 			UsageModel: pulumi.String("standard"),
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
///     cloudflare = {
///       source = "pulumi/cloudflare"
///     }
///   }
/// }
///
/// resource "cloudflare_worker_version" "example_worker_version" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   account_id = "023e105f4ecef8ad9ca31a8372d0c353"
///   worker_id  = "worker_id"
///   annotations = {
///     workers_message = "Fixed bug."
///     workers_tag     = "v1.0.1"
///   }
///   assets = {
///     config = {
///       base_path          = "/docs/"
///       html_handling      = "auto-trailing-slash"
///       not_found_handling = "404-page"
///       run_worker_first   = []
///     }
///     jwt = "jwt"
///   }
///   bindings = [{
///     name = "MY_ENV_VAR"
///     text = "my_data"
///     type = "plain_text"
///   }]
///   cache_options = {
///     enabled             = true
///     cross_version_cache = true
///   }
///   compatibility_date  = "2021-01-01T00:00:00Z"
///   compatibility_flags = ["nodejs_compat"]
///   containers = [{
///     class_name = "MyDurableObject"
///   }]
///   exports = {
///     "Admin" = {
///       type = "worker"
///       cache = {
///         enabled = true
///       }
///       state = "created"
///     }
///     "Counter" = {
///       storage   = "sqlite"
///       type      = "durable-object"
///       container = "my-container"
///       state     = "created"
///     }
///     "OldCounter" = {
///       renamed_to = "Counter"
///       state      = "renamed"
///       type       = "durable-object"
///     }
///     "default" = {
///       type = "worker"
///       cache = {
///         enabled = false
///       }
///       state = "created"
///     }
///   }
///   limits = {
///     cpu_ms      = 50
///     subrequests = 1000
///   }
///   main_module = "index.js"
///   migrations = {
///     deleted_classes    = ["string"]
///     new_classes        = ["string"]
///     new_sqlite_classes = ["string"]
///     new_tag            = "v2"
///     old_tag            = "v1"
///     renamed_classes = [{
///       from = "from"
///       to   = "to"
///     }]
///     transferred_classes = [{
///       from        = "from"
///       from_script = "from_script"
///       to          = "to"
///     }]
///   }
///   modules = [{
///     content_base64 = "ZXhwb3J0IGRlZmF1bHQgewogIGFzeW5jIGZldGNoKHJlcXVlc3QsIGVudiwgY3R4KSB7CiAgICByZXR1cm4gbmV3IFJlc3BvbnNlKCdIZWxsbyBXb3JsZCEnKQogIH0KfQ=="
///     content_type   = "application/javascript+module"
///     name           = "index.js"
///   }]
///   package_dependencies = [{
///     installed_version    = "4.17.22"
///     name                 = "lodash"
///     package_json_version = "^4.17.21"
///   }]
///   placement = {
///     mode = "smart"
///   }
///   usage_model = "standard"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.cloudflare.WorkerVersion;
/// import com.pulumi.cloudflare.WorkerVersionArgs;
/// import com.pulumi.cloudflare.inputs.WorkerVersionAnnotationsArgs;
/// import com.pulumi.cloudflare.inputs.WorkerVersionAssetsArgs;
/// import com.pulumi.cloudflare.inputs.WorkerVersionAssetsConfigArgs;
/// import com.pulumi.cloudflare.inputs.WorkerVersionBindingArgs;
/// import com.pulumi.cloudflare.inputs.WorkerVersionCacheOptionsArgs;
/// import com.pulumi.cloudflare.inputs.WorkerVersionContainerArgs;
/// import com.pulumi.cloudflare.inputs.WorkerVersionExportsArgs;
/// import com.pulumi.cloudflare.inputs.WorkerVersionExportsCacheArgs;
/// import com.pulumi.cloudflare.inputs.WorkerVersionLimitsArgs;
/// import com.pulumi.cloudflare.inputs.WorkerVersionMigrationsArgs;
/// import com.pulumi.cloudflare.inputs.WorkerVersionMigrationsRenamedClassArgs;
/// import com.pulumi.cloudflare.inputs.WorkerVersionMigrationsTransferredClassArgs;
/// import com.pulumi.cloudflare.inputs.WorkerVersionModuleArgs;
/// import com.pulumi.cloudflare.inputs.WorkerVersionPackageDependencyArgs;
/// import com.pulumi.cloudflare.inputs.WorkerVersionPlacementArgs;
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
///         var exampleWorkerVersion = new WorkerVersion("exampleWorkerVersion", WorkerVersionArgs.builder()
///             .accountId("023e105f4ecef8ad9ca31a8372d0c353")
///             .workerId("worker_id")
///             .annotations(WorkerVersionAnnotationsArgs.builder()
///                 .workersMessage("Fixed bug.")
///                 .workersTag("v1.0.1")
///                 .build())
///             .assets(WorkerVersionAssetsArgs.builder()
///                 .config(WorkerVersionAssetsConfigArgs.builder()
///                     .basePath("/docs/")
///                     .htmlHandling("auto-trailing-slash")
///                     .notFoundHandling("404-page")
///                     .runWorkerFirst()
///                     .build())
///                 .jwt("jwt")
///                 .build())
///             .bindings(WorkerVersionBindingArgs.builder()
///                 .name("MY_ENV_VAR")
///                 .text("my_data")
///                 .type("plain_text")
///                 .build())
///             .cacheOptions(WorkerVersionCacheOptionsArgs.builder()
///                 .enabled(true)
///                 .crossVersionCache(true)
///                 .build())
///             .compatibilityDate("2021-01-01T00:00:00Z")
///             .compatibilityFlags("nodejs_compat")
///             .containers(WorkerVersionContainerArgs.builder()
///                 .className("MyDurableObject")
///                 .build())
///             .exports(Map.ofEntries(
///                 Map.entry("Admin", WorkerVersionExportsArgs.builder()
///                     .type("worker")
///                     .cache(WorkerVersionExportsCacheArgs.builder()
///                         .enabled(true)
///                         .build())
///                     .state("created")
///                     .build()),
///                 Map.entry("Counter", WorkerVersionExportsArgs.builder()
///                     .storage("sqlite")
///                     .type("durable-object")
///                     .container("my-container")
///                     .state("created")
///                     .build()),
///                 Map.entry("OldCounter", WorkerVersionExportsArgs.builder()
///                     .renamedTo("Counter")
///                     .state("renamed")
///                     .type("durable-object")
///                     .build()),
///                 Map.entry("default", WorkerVersionExportsArgs.builder()
///                     .type("worker")
///                     .cache(WorkerVersionExportsCacheArgs.builder()
///                         .enabled(false)
///                         .build())
///                     .state("created")
///                     .build())
///             ))
///             .limits(WorkerVersionLimitsArgs.builder()
///                 .cpuMs(50)
///                 .subrequests(1000)
///                 .build())
///             .mainModule("index.js")
///             .migrations(WorkerVersionMigrationsArgs.builder()
///                 .deletedClasses("string")
///                 .newClasses("string")
///                 .newSqliteClasses("string")
///                 .newTag("v2")
///                 .oldTag("v1")
///                 .renamedClasses(WorkerVersionMigrationsRenamedClassArgs.builder()
///                     .from("from")
///                     .to("to")
///                     .build())
///                 .transferredClasses(WorkerVersionMigrationsTransferredClassArgs.builder()
///                     .from("from")
///                     .fromScript("from_script")
///                     .to("to")
///                     .build())
///                 .build())
///             .modules(WorkerVersionModuleArgs.builder()
///                 .contentBase64("ZXhwb3J0IGRlZmF1bHQgewogIGFzeW5jIGZldGNoKHJlcXVlc3QsIGVudiwgY3R4KSB7CiAgICByZXR1cm4gbmV3IFJlc3BvbnNlKCdIZWxsbyBXb3JsZCEnKQogIH0KfQ==")
///                 .contentType("application/javascript+module")
///                 .name("index.js")
///                 .build())
///             .packageDependencies(WorkerVersionPackageDependencyArgs.builder()
///                 .installedVersion("4.17.22")
///                 .name("lodash")
///                 .packageJsonVersion("^4.17.21")
///                 .build())
///             .placement(WorkerVersionPlacementArgs.builder()
///                 .mode("smart")
///                 .build())
///             .usageModel("standard")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   exampleWorkerVersion:
///     type: cloudflare:WorkerVersion
///     name: example_worker_version
///     properties:
///       accountId: 023e105f4ecef8ad9ca31a8372d0c353
///       workerId: worker_id
///       annotations:
///         workersMessage: Fixed bug.
///         workersTag: v1.0.1
///       assets:
///         config:
///           basePath: /docs/
///           htmlHandling: auto-trailing-slash
///           notFoundHandling: 404-page
///           runWorkerFirst: []
///         jwt: jwt
///       bindings:
///         - name: MY_ENV_VAR
///           text: my_data
///           type: plain_text
///       cacheOptions:
///         enabled: true
///         crossVersionCache: true
///       compatibilityDate: 2021-01-01T00:00:00Z
///       compatibilityFlags:
///         - nodejs_compat
///       containers:
///         - className: MyDurableObject
///       exports:
///         Admin:
///           type: worker
///           cache:
///             enabled: true
///           state: created
///         Counter:
///           storage: sqlite
///           type: durable-object
///           container: my-container
///           state: created
///         OldCounter:
///           renamedTo: Counter
///           state: renamed
///           type: durable-object
///         default:
///           type: worker
///           cache:
///             enabled: false
///           state: created
///       limits:
///         cpuMs: 50
///         subrequests: 1000
///       mainModule: index.js
///       migrations:
///         deletedClasses:
///           - string
///         newClasses:
///           - string
///         newSqliteClasses:
///           - string
///         newTag: v2
///         oldTag: v1
///         renamedClasses:
///           - from: from
///             to: to
///         transferredClasses:
///           - from: from
///             fromScript: from_script
///             to: to
///       modules:
///         - contentBase64: ZXhwb3J0IGRlZmF1bHQgewogIGFzeW5jIGZldGNoKHJlcXVlc3QsIGVudiwgY3R4KSB7CiAgICByZXR1cm4gbmV3IFJlc3BvbnNlKCdIZWxsbyBXb3JsZCEnKQogIH0KfQ==
///           contentType: application/javascript+module
///           name: index.js
///       packageDependencies:
///         - installedVersion: 4.17.22
///           name: lodash
///           packageJsonVersion: ^4.17.21
///       placement:
///         mode: smart
///       usageModel: standard
/// ```
///
///
/// ## Import
///
/// ```sh
/// $ pulumi import cloudflare:index/workerVersion:WorkerVersion example '<account_id>/<worker_id>/<version_id>'
/// ```
class WorkerVersion extends pulumi.CustomResource {
  /// Identifier.
  late final pulumi.Output<String> accountId;
  /// Metadata about the version.
  late final pulumi.Output<WorkerVersionAnnotations> annotations;
  /// Configuration for assets within a Worker.
  late final pulumi.Output<WorkerVersionAssets?> assets;
  /// Email of the user who created the version.
  late final pulumi.Output<String> authorEmail;
  /// Identifier of the user who created the version.
  late final pulumi.Output<String> authorId;
  /// Bindings attached to the version, as an array of objects that
  /// each name themselves. A create or patch request can send
  /// `bindings` or `env`, and a read returns both. A request that
  /// sends both fails with error 10021.
  late final pulumi.Output<List<WorkerVersionBinding>?> bindings;
  /// Global CacheW configuration for the Worker. When caching is on,
  /// the platform provisions a `cloudflare.app` zone for the Worker.
  /// A `type: worker` entry in the `exports` map can override this
  /// value for a single entrypoint.
  late final pulumi.Output<WorkerVersionCacheOptions> cacheOptions;
  /// Date indicating targeted support in the Workers runtime. Backwards incompatible fixes to the runtime following this date will not affect this Worker.
  late final pulumi.Output<String?> compatibilityDate;
  /// Enables or disables specific Workers runtime features, such as upcoming features or changes outside the `compatibilityDate`.
  ///
  /// Responses list only the flags this version sets explicitly and exclude behavior that `compatibilityDate` enables. Responses omit the field when the list is empty, so a missing field means the version sets zero flags.
  late final pulumi.Output<List<String>> compatibilityFlags;
  /// List of containers attached to a Worker. Containers can only be attached to Durable Object classes of this Worker script.
  late final pulumi.Output<List<WorkerVersionContainer>?> containers;
  /// When the version was created.
  late final pulumi.Output<String> createdOn;
  /// If true, a deployment will be created that sends 100% of traffic to the new version.
  late final pulumi.Output<bool?> deploy;
  /// Declarative exports for the version, including Durable Object
  /// classes (with their `storage` backend) and named Worker
  /// entrypoints. On reads, tombstoned lifecycle entries are
  /// omitted, so only live exports (`created` and
  /// `expecting-transfer`) are returned. `exports` and `migrations`
  /// are mutually exclusive on upload.
  late final pulumi.Output<Map<String, WorkerVersionExports>?> exports;
  /// Summary of the declarative exports reconciliation that ran on this upload. Populated only when the uploaded metadata included an `exports` block. Durable Object entries drive reconciliation; `type: worker` entries do not contribute to this summary.
  late final pulumi.Output<WorkerVersionExportsReconciliation> exportsReconciliation;
  /// Optional properties to include in the response. `modules` includes the `modules` property, which contains code and may add several megabytes to the response size. `modules,sourcemaps` also includes the version's source maps in `modules`.
  /// Available values: "modules", "modules,sourcemaps".
  late final pulumi.Output<String?> include;
  /// Resource limits enforced at runtime.
  late final pulumi.Output<WorkerVersionLimits> limits;
  /// The name of the main module in the `modules` array (e.g. the name of the module that exports a `fetch` handler).
  late final pulumi.Output<String?> mainModule;
  /// The base64-encoded main script content. This is only returned for service worker syntax workers (not ES modules). Used when importing existing workers that use the older service worker syntax.
  late final pulumi.Output<String> mainScriptBase64;
  /// Durable Object migration tag. Set when the version is deployed. Omitted if the version has not been deployed or the Worker does not use Durable Objects.
  late final pulumi.Output<String> migrationTag;
  /// Migrations for Durable Objects associated with the version. Migrations are applied when the version is deployed.
  late final pulumi.Output<WorkerVersionMigrations?> migrations;
  /// Code, sourcemaps, and other content used at runtime.
  ///
  /// Source maps use content type `application/source-map`. Responses include them only when requested with
  /// `include=modules,sourcemaps`. Workers stores the source map fields used to remap stack traces, so a returned
  /// source map is equivalent to the uploaded file but not byte-identical.
  ///
  /// This includes [`_headers`](https://developers.cloudflare.com/workers/static-assets/headers/#custom-headers) and
  /// [`_redirects`](https://developers.cloudflare.com/workers/static-assets/redirects/) files used to configure
  /// [Static Assets](https://developers.cloudflare.com/workers/static-assets/). `_headers` and `_redirects` files should be
  /// included as modules named `_headers` and `_redirects` with content type `text/plain`.
  late final pulumi.Output<List<WorkerVersionModule>?> modules;
  /// The integer version number, starting from one.
  late final pulumi.Output<int> number;
  /// The list of npm packages that were installed and used when this Worker
  /// version was built.
  late final pulumi.Output<List<WorkerVersionPackageDependency>?> packageDependencies;
  /// Configuration for [Smart Placement](https://developers.cloudflare.com/workers/configuration/smart-placement). Specify mode='smart' for Smart Placement, or one of region/hostname/host.
  late final pulumi.Output<WorkerVersionPlacement?> placement;
  /// The client used to create the version.
  late final pulumi.Output<String> source;
  /// Time in milliseconds spent on [Worker startup](https://developers.cloudflare.com/workers/platform/limits/#worker-startup-time).
  late final pulumi.Output<int> startupTimeMs;
  /// All routable URLs that always point to this version. Does not include alias URLs, since aliases can be updated to point to a different version.
  late final pulumi.Output<List<String>> urls;
  /// Usage model for the version.
  /// Available values: "standard", "bundled", "unbound".
  late final pulumi.Output<String> usageModel;
  /// Identifier for the Worker, which can be ID or name.
  late final pulumi.Output<String> workerId;

  /// Creates a new [WorkerVersion].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [WorkerVersion]. {@macro pulumi_index_worker_version_worker_version_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  WorkerVersion(
    String name, {
    WorkerVersionArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'cloudflare:index/workerVersion:WorkerVersion',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '6.25.0').merge(options),
        ) {
    accountId = registerOutput<String>('accountId');
    annotations = registerOutput<WorkerVersionAnnotations>('annotations', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return WorkerVersionAnnotations.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    assets = registerOutput<WorkerVersionAssets?>('assets', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return WorkerVersionAssets.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    authorEmail = registerOutput<String>('authorEmail');
    authorId = registerOutput<String>('authorId');
    bindings = registerOutput<List<WorkerVersionBinding>?>('bindings', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<WorkerVersionBinding>(guardedValue, (value) => WorkerVersionBinding.fromMap((value as Map).cast<String, dynamic>())); });
    cacheOptions = registerOutput<WorkerVersionCacheOptions>('cacheOptions', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return WorkerVersionCacheOptions.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    compatibilityDate = registerOutput<String?>('compatibilityDate');
    compatibilityFlags = registerOutput<List<String>>('compatibilityFlags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    containers = registerOutput<List<WorkerVersionContainer>?>('containers', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<WorkerVersionContainer>(guardedValue, (value) => WorkerVersionContainer.fromMap((value as Map).cast<String, dynamic>())); });
    createdOn = registerOutput<String>('createdOn');
    deploy = registerOutput<bool?>('deploy');
    exports = registerOutput<Map<String, WorkerVersionExports>?>('exports', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeMapValues<WorkerVersionExports>(guardedValue, (value) => WorkerVersionExports.fromMap((value as Map).cast<String, dynamic>())); });
    exportsReconciliation = registerOutput<WorkerVersionExportsReconciliation>('exportsReconciliation', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return WorkerVersionExportsReconciliation.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    include = registerOutput<String?>('include');
    limits = registerOutput<WorkerVersionLimits>('limits', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return WorkerVersionLimits.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    mainModule = registerOutput<String?>('mainModule');
    mainScriptBase64 = registerOutput<String>('mainScriptBase64');
    migrationTag = registerOutput<String>('migrationTag');
    migrations = registerOutput<WorkerVersionMigrations?>('migrations', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return WorkerVersionMigrations.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    modules = registerOutput<List<WorkerVersionModule>?>('modules', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<WorkerVersionModule>(guardedValue, (value) => WorkerVersionModule.fromMap((value as Map).cast<String, dynamic>())); });
    number = registerOutput<int>('number');
    packageDependencies = registerOutput<List<WorkerVersionPackageDependency>?>('packageDependencies', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<WorkerVersionPackageDependency>(guardedValue, (value) => WorkerVersionPackageDependency.fromMap((value as Map).cast<String, dynamic>())); });
    placement = registerOutput<WorkerVersionPlacement?>('placement', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return WorkerVersionPlacement.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    source = registerOutput<String>('source');
    startupTimeMs = registerOutput<int>('startupTimeMs');
    urls = registerOutput<List<String>>('urls', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    usageModel = registerOutput<String>('usageModel');
    workerId = registerOutput<String>('workerId');
  }

  /// Gets an existing [WorkerVersion] resource's state with the given [name] and [id].
  static WorkerVersion get(
    String name,
    pulumi.Input<String> id, {
    WorkerVersionState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return WorkerVersion._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  WorkerVersion._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'cloudflare:index/workerVersion:WorkerVersion',
          name,
          pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    accountId = registerOutput<String>('accountId');
    annotations = registerOutput<WorkerVersionAnnotations>('annotations', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return WorkerVersionAnnotations.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    assets = registerOutput<WorkerVersionAssets?>('assets', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return WorkerVersionAssets.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    authorEmail = registerOutput<String>('authorEmail');
    authorId = registerOutput<String>('authorId');
    bindings = registerOutput<List<WorkerVersionBinding>?>('bindings', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<WorkerVersionBinding>(guardedValue, (value) => WorkerVersionBinding.fromMap((value as Map).cast<String, dynamic>())); });
    cacheOptions = registerOutput<WorkerVersionCacheOptions>('cacheOptions', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return WorkerVersionCacheOptions.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    compatibilityDate = registerOutput<String?>('compatibilityDate');
    compatibilityFlags = registerOutput<List<String>>('compatibilityFlags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    containers = registerOutput<List<WorkerVersionContainer>?>('containers', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<WorkerVersionContainer>(guardedValue, (value) => WorkerVersionContainer.fromMap((value as Map).cast<String, dynamic>())); });
    createdOn = registerOutput<String>('createdOn');
    deploy = registerOutput<bool?>('deploy');
    exports = registerOutput<Map<String, WorkerVersionExports>?>('exports', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeMapValues<WorkerVersionExports>(guardedValue, (value) => WorkerVersionExports.fromMap((value as Map).cast<String, dynamic>())); });
    exportsReconciliation = registerOutput<WorkerVersionExportsReconciliation>('exportsReconciliation', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return WorkerVersionExportsReconciliation.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    include = registerOutput<String?>('include');
    limits = registerOutput<WorkerVersionLimits>('limits', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return WorkerVersionLimits.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    mainModule = registerOutput<String?>('mainModule');
    mainScriptBase64 = registerOutput<String>('mainScriptBase64');
    migrationTag = registerOutput<String>('migrationTag');
    migrations = registerOutput<WorkerVersionMigrations?>('migrations', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return WorkerVersionMigrations.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    modules = registerOutput<List<WorkerVersionModule>?>('modules', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<WorkerVersionModule>(guardedValue, (value) => WorkerVersionModule.fromMap((value as Map).cast<String, dynamic>())); });
    number = registerOutput<int>('number');
    packageDependencies = registerOutput<List<WorkerVersionPackageDependency>?>('packageDependencies', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<WorkerVersionPackageDependency>(guardedValue, (value) => WorkerVersionPackageDependency.fromMap((value as Map).cast<String, dynamic>())); });
    placement = registerOutput<WorkerVersionPlacement?>('placement', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return WorkerVersionPlacement.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    source = registerOutput<String>('source');
    startupTimeMs = registerOutput<int>('startupTimeMs');
    urls = registerOutput<List<String>>('urls', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    usageModel = registerOutput<String>('usageModel');
    workerId = registerOutput<String>('workerId');
  }

  /// Creates a typed reference to an existing [WorkerVersion] resource.
  WorkerVersion.reference(String urn)
    : super(
        'cloudflare:index/workerVersion:WorkerVersion',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    accountId = registerOutput<String>('accountId');
    annotations = registerOutput<WorkerVersionAnnotations>('annotations', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return WorkerVersionAnnotations.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    assets = registerOutput<WorkerVersionAssets?>('assets', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return WorkerVersionAssets.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    authorEmail = registerOutput<String>('authorEmail');
    authorId = registerOutput<String>('authorId');
    bindings = registerOutput<List<WorkerVersionBinding>?>('bindings', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<WorkerVersionBinding>(guardedValue, (value) => WorkerVersionBinding.fromMap((value as Map).cast<String, dynamic>())); });
    cacheOptions = registerOutput<WorkerVersionCacheOptions>('cacheOptions', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return WorkerVersionCacheOptions.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    compatibilityDate = registerOutput<String?>('compatibilityDate');
    compatibilityFlags = registerOutput<List<String>>('compatibilityFlags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    containers = registerOutput<List<WorkerVersionContainer>?>('containers', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<WorkerVersionContainer>(guardedValue, (value) => WorkerVersionContainer.fromMap((value as Map).cast<String, dynamic>())); });
    createdOn = registerOutput<String>('createdOn');
    deploy = registerOutput<bool?>('deploy');
    exports = registerOutput<Map<String, WorkerVersionExports>?>('exports', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeMapValues<WorkerVersionExports>(guardedValue, (value) => WorkerVersionExports.fromMap((value as Map).cast<String, dynamic>())); });
    exportsReconciliation = registerOutput<WorkerVersionExportsReconciliation>('exportsReconciliation', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return WorkerVersionExportsReconciliation.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    include = registerOutput<String?>('include');
    limits = registerOutput<WorkerVersionLimits>('limits', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return WorkerVersionLimits.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    mainModule = registerOutput<String?>('mainModule');
    mainScriptBase64 = registerOutput<String>('mainScriptBase64');
    migrationTag = registerOutput<String>('migrationTag');
    migrations = registerOutput<WorkerVersionMigrations?>('migrations', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return WorkerVersionMigrations.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    modules = registerOutput<List<WorkerVersionModule>?>('modules', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<WorkerVersionModule>(guardedValue, (value) => WorkerVersionModule.fromMap((value as Map).cast<String, dynamic>())); });
    number = registerOutput<int>('number');
    packageDependencies = registerOutput<List<WorkerVersionPackageDependency>?>('packageDependencies', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<WorkerVersionPackageDependency>(guardedValue, (value) => WorkerVersionPackageDependency.fromMap((value as Map).cast<String, dynamic>())); });
    placement = registerOutput<WorkerVersionPlacement?>('placement', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return WorkerVersionPlacement.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    source = registerOutput<String>('source');
    startupTimeMs = registerOutput<int>('startupTimeMs');
    urls = registerOutput<List<String>>('urls', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    usageModel = registerOutput<String>('usageModel');
    workerId = registerOutput<String>('workerId');
  }
}
