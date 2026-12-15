export default [
  {
    files: ["src/**/*.js", "test/**/*.js"],
    rules: {
      "no-restricted-syntax": [
        "error",
        {
          selector: "BinaryExpression[operator='==']",
          message: "Usa === y convierte los tipos de forma explícita si hace falta.",
        },
      ],
    },
  },
];
