test_that("dashboard log formatting escapes HTML before rendering", {
  expect_identical(format_courier_log_entry("<tag>&"), "&lt;tag&gt;&amp;")
  expect_identical(
    format_courier_log_entry("[ERR] <tag>&"),
    '<span class="sync-log-error">&lt;tag&gt;&amp;</span>'
  )
})
