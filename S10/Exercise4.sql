// --------------------------------------------------
// 1. Retrieve ALL records
// --------------------------------------------------
db.customer_support_ticket.find();


// --------------------------------------------------
// 2. Retrieve tickets that are still OPEN
// --------------------------------------------------
db.customer_support_ticket.find({ status: "Open" });


// --------------------------------------------------
// 3. Open tickets sorted by creation time (ascending)
// --------------------------------------------------
db.customer_support_ticket
  .find({ status: "Open" })
  .sort({ created_at: 1 });


// --------------------------------------------------
// 4. Tickets raised by a specific customer (Priya Gupta)
// --------------------------------------------------
db.customer_support_ticket.find({ customer_name: "Priya Gupta" });


// --------------------------------------------------
// 5. Tickets related to REFUND issues
// --------------------------------------------------
db.customer_support_ticket.find({ issue_type: "Refund" });


// --------------------------------------------------
// 6. Tickets resolved between 2025-01-05 and 2025-01-06
// --------------------------------------------------
db.customer_support_ticket.find({
  resolved_at: {
    $gte: "2025-01-05T00:00:00Z",
    $lte: "2025-01-06T23:59:59Z"
  }
});


// --------------------------------------------------
// 7. Last 2 records from year 2025, sorted by customer name
// --------------------------------------------------
db.customer_support_ticket
  .find({ created_at: { $regex: "^2025" } })
  .sort({ customer_name: 1 })
  .limit(2);
