# Benchmarks for TypeScript Compilation

All projects are using the  `aws-typescript` template, with some config changes.

## Default

No changes

## ESM

Updated to use ESM https://www.pulumi.com/docs/iac/languages-sdks/javascript/#native-esm-support.
This uses ts-node@10.

## JavaScript

`typescript: false`, runs a pre-compiled .js file

## TSNode10

Uses ts-node@10

## TSX

Uses TSX for transpiling

## Type Stripping

`typescript: false`, but run the .ts file directly using Node.js type stripping https://nodejs.org/api/typescript.html#type-stripping

## TSC

Compile the template with `tsc` and `tsgo`.
