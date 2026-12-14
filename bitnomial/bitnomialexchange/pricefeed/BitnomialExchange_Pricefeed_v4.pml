/*
 * Bitnomial Pricefeed
 *
 * Generated from the binary model. Every record is a run of fields, and spin checks the two
 * claims the model's rules call for: that encoding a record writes the bytes its fields say,
 * and that decoding those bytes gives the record back and consumes exactly what was written.
 *
 * A field is the bytes it occupies. Nothing is read as an integer: spin evaluates an int in
 * 32 bits, as TLC does, so a field wider than that has no range a checker could enumerate,
 * and bytes are exact at any width. No rule stated here depends on a value.
 *
 * Each record is checked at four patterns: every byte zero, every byte the space a text
 * field pads with, every byte with all bits set, and the ramp - each byte holding where it
 * lies, which is what catches a field written or read out of place.
 *
 * What this definition does not state, and the model does:
 *   - a Reassemble rule
 *   - the dispatch that chooses a message by its type
 *   - a run counted by a field
 *
 * License: MIT No Attribution
 */

/* ---- The wire ---------------------------------------------------------------- */

/* the widest record this protocol states, which is the most a check writes at once */
#define WIRE 41

/* the bytes a record is written to and read back from */
byte wire[WIRE];

/* where the next byte is written or read, so a nested record carries on from its holder */
int at;

/* ---- Btp Header: 12 bytes ---------------------------------------------------- */

/* Btp header, carried by every message: it describes how the body is encoded */
typedef BtpHeader {
  byte protocol_id[2];
  byte version[2];
  byte sequence_id[4];
  byte body_encoding[2];
  byte body_length[2]
};

int btp_header_at;

/* every byte of Btp Header set to one value */
inline fill_btp_header(btp_header_record, btp_header_value) {
  btp_header_at = 0;
  do
  :: btp_header_at < 2 -> btp_header_record.protocol_id[btp_header_at] = btp_header_value; btp_header_at = btp_header_at + 1
  :: else -> break
  od;
  btp_header_at = 0;
  do
  :: btp_header_at < 2 -> btp_header_record.version[btp_header_at] = btp_header_value; btp_header_at = btp_header_at + 1
  :: else -> break
  od;
  btp_header_at = 0;
  do
  :: btp_header_at < 4 -> btp_header_record.sequence_id[btp_header_at] = btp_header_value; btp_header_at = btp_header_at + 1
  :: else -> break
  od;
  btp_header_at = 0;
  do
  :: btp_header_at < 2 -> btp_header_record.body_encoding[btp_header_at] = btp_header_value; btp_header_at = btp_header_at + 1
  :: else -> break
  od;
  btp_header_at = 0;
  do
  :: btp_header_at < 2 -> btp_header_record.body_length[btp_header_at] = btp_header_value; btp_header_at = btp_header_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Btp Header set to where it lies, so a field read out of place says so */
inline ramp_btp_header(btp_header_record, btp_header_base) {
  btp_header_at = 0;
  do
  :: btp_header_at < 2 -> btp_header_record.protocol_id[btp_header_at] = (btp_header_base + 0 + btp_header_at + 1) % 256; btp_header_at = btp_header_at + 1
  :: else -> break
  od;
  btp_header_at = 0;
  do
  :: btp_header_at < 2 -> btp_header_record.version[btp_header_at] = (btp_header_base + 2 + btp_header_at + 1) % 256; btp_header_at = btp_header_at + 1
  :: else -> break
  od;
  btp_header_at = 0;
  do
  :: btp_header_at < 4 -> btp_header_record.sequence_id[btp_header_at] = (btp_header_base + 4 + btp_header_at + 1) % 256; btp_header_at = btp_header_at + 1
  :: else -> break
  od;
  btp_header_at = 0;
  do
  :: btp_header_at < 2 -> btp_header_record.body_encoding[btp_header_at] = (btp_header_base + 8 + btp_header_at + 1) % 256; btp_header_at = btp_header_at + 1
  :: else -> break
  od;
  btp_header_at = 0;
  do
  :: btp_header_at < 2 -> btp_header_record.body_length[btp_header_at] = (btp_header_base + 10 + btp_header_at + 1) % 256; btp_header_at = btp_header_at + 1
  :: else -> break
  od;
  skip
}

/* Btp Header to the wire, 12 bytes from where the cursor stands */
inline encode_btp_header(btp_header_record) {
  btp_header_at = 0;
  do
  :: btp_header_at < 2 -> wire[at] = btp_header_record.protocol_id[btp_header_at]; at = at + 1; btp_header_at = btp_header_at + 1
  :: else -> break
  od;
  btp_header_at = 0;
  do
  :: btp_header_at < 2 -> wire[at] = btp_header_record.version[btp_header_at]; at = at + 1; btp_header_at = btp_header_at + 1
  :: else -> break
  od;
  btp_header_at = 0;
  do
  :: btp_header_at < 4 -> wire[at] = btp_header_record.sequence_id[btp_header_at]; at = at + 1; btp_header_at = btp_header_at + 1
  :: else -> break
  od;
  btp_header_at = 0;
  do
  :: btp_header_at < 2 -> wire[at] = btp_header_record.body_encoding[btp_header_at]; at = at + 1; btp_header_at = btp_header_at + 1
  :: else -> break
  od;
  btp_header_at = 0;
  do
  :: btp_header_at < 2 -> wire[at] = btp_header_record.body_length[btp_header_at]; at = at + 1; btp_header_at = btp_header_at + 1
  :: else -> break
  od;
  skip
}

/* Btp Header off the wire, 12 bytes from where the cursor stands */
inline decode_btp_header(btp_header_record) {
  btp_header_at = 0;
  do
  :: btp_header_at < 2 -> btp_header_record.protocol_id[btp_header_at] = wire[at]; at = at + 1; btp_header_at = btp_header_at + 1
  :: else -> break
  od;
  btp_header_at = 0;
  do
  :: btp_header_at < 2 -> btp_header_record.version[btp_header_at] = wire[at]; at = at + 1; btp_header_at = btp_header_at + 1
  :: else -> break
  od;
  btp_header_at = 0;
  do
  :: btp_header_at < 4 -> btp_header_record.sequence_id[btp_header_at] = wire[at]; at = at + 1; btp_header_at = btp_header_at + 1
  :: else -> break
  od;
  btp_header_at = 0;
  do
  :: btp_header_at < 2 -> btp_header_record.body_encoding[btp_header_at] = wire[at]; at = at + 1; btp_header_at = btp_header_at + 1
  :: else -> break
  od;
  btp_header_at = 0;
  do
  :: btp_header_at < 2 -> btp_header_record.body_length[btp_header_at] = wire[at]; at = at + 1; btp_header_at = btp_header_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Btp Header is what was written, byte for byte */
inline equal_btp_header(btp_header_read, btp_header_written) {
  btp_header_at = 0;
  do
  :: btp_header_at < 2 -> assert(btp_header_read.protocol_id[btp_header_at] == btp_header_written.protocol_id[btp_header_at]); btp_header_at = btp_header_at + 1
  :: else -> break
  od;
  btp_header_at = 0;
  do
  :: btp_header_at < 2 -> assert(btp_header_read.version[btp_header_at] == btp_header_written.version[btp_header_at]); btp_header_at = btp_header_at + 1
  :: else -> break
  od;
  btp_header_at = 0;
  do
  :: btp_header_at < 4 -> assert(btp_header_read.sequence_id[btp_header_at] == btp_header_written.sequence_id[btp_header_at]); btp_header_at = btp_header_at + 1
  :: else -> break
  od;
  btp_header_at = 0;
  do
  :: btp_header_at < 2 -> assert(btp_header_read.body_encoding[btp_header_at] == btp_header_written.body_encoding[btp_header_at]); btp_header_at = btp_header_at + 1
  :: else -> break
  od;
  btp_header_at = 0;
  do
  :: btp_header_at < 2 -> assert(btp_header_read.body_length[btp_header_at] == btp_header_written.body_length[btp_header_at]); btp_header_at = btp_header_at + 1
  :: else -> break
  od;
  skip
}

/* ---- List Products Request: 8 bytes ------------------------------------------ */

/* List Products request (BTP version 4 onward): asks for the products currently available for subscription, answered with one Product Listing per product and a Product Listing End */
typedef ListProductsRequest {
  byte list_products_id[8]
};

int list_products_request_at;

/* every byte of List Products Request set to one value */
inline fill_list_products_request(list_products_request_record, list_products_request_value) {
  list_products_request_at = 0;
  do
  :: list_products_request_at < 8 -> list_products_request_record.list_products_id[list_products_request_at] = list_products_request_value; list_products_request_at = list_products_request_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of List Products Request set to where it lies, so a field read out of place says so */
inline ramp_list_products_request(list_products_request_record, list_products_request_base) {
  list_products_request_at = 0;
  do
  :: list_products_request_at < 8 -> list_products_request_record.list_products_id[list_products_request_at] = (list_products_request_base + 0 + list_products_request_at + 1) % 256; list_products_request_at = list_products_request_at + 1
  :: else -> break
  od;
  skip
}

/* List Products Request to the wire, 8 bytes from where the cursor stands */
inline encode_list_products_request(list_products_request_record) {
  list_products_request_at = 0;
  do
  :: list_products_request_at < 8 -> wire[at] = list_products_request_record.list_products_id[list_products_request_at]; at = at + 1; list_products_request_at = list_products_request_at + 1
  :: else -> break
  od;
  skip
}

/* List Products Request off the wire, 8 bytes from where the cursor stands */
inline decode_list_products_request(list_products_request_record) {
  list_products_request_at = 0;
  do
  :: list_products_request_at < 8 -> list_products_request_record.list_products_id[list_products_request_at] = wire[at]; at = at + 1; list_products_request_at = list_products_request_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of List Products Request is what was written, byte for byte */
inline equal_list_products_request(list_products_request_read, list_products_request_written) {
  list_products_request_at = 0;
  do
  :: list_products_request_at < 8 -> assert(list_products_request_read.list_products_id[list_products_request_at] == list_products_request_written.list_products_id[list_products_request_at]); list_products_request_at = list_products_request_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Product Listing: 16 bytes ----------------------------------------------- */

/* Product Listing (BTP version 4 onward): one per available product in reply to a List Products request */
typedef ProductListing {
  byte list_products_id[8];
  byte product_id[8]
};

int product_listing_at;

/* every byte of Product Listing set to one value */
inline fill_product_listing(product_listing_record, product_listing_value) {
  product_listing_at = 0;
  do
  :: product_listing_at < 8 -> product_listing_record.list_products_id[product_listing_at] = product_listing_value; product_listing_at = product_listing_at + 1
  :: else -> break
  od;
  product_listing_at = 0;
  do
  :: product_listing_at < 8 -> product_listing_record.product_id[product_listing_at] = product_listing_value; product_listing_at = product_listing_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Product Listing set to where it lies, so a field read out of place says so */
inline ramp_product_listing(product_listing_record, product_listing_base) {
  product_listing_at = 0;
  do
  :: product_listing_at < 8 -> product_listing_record.list_products_id[product_listing_at] = (product_listing_base + 0 + product_listing_at + 1) % 256; product_listing_at = product_listing_at + 1
  :: else -> break
  od;
  product_listing_at = 0;
  do
  :: product_listing_at < 8 -> product_listing_record.product_id[product_listing_at] = (product_listing_base + 8 + product_listing_at + 1) % 256; product_listing_at = product_listing_at + 1
  :: else -> break
  od;
  skip
}

/* Product Listing to the wire, 16 bytes from where the cursor stands */
inline encode_product_listing(product_listing_record) {
  product_listing_at = 0;
  do
  :: product_listing_at < 8 -> wire[at] = product_listing_record.list_products_id[product_listing_at]; at = at + 1; product_listing_at = product_listing_at + 1
  :: else -> break
  od;
  product_listing_at = 0;
  do
  :: product_listing_at < 8 -> wire[at] = product_listing_record.product_id[product_listing_at]; at = at + 1; product_listing_at = product_listing_at + 1
  :: else -> break
  od;
  skip
}

/* Product Listing off the wire, 16 bytes from where the cursor stands */
inline decode_product_listing(product_listing_record) {
  product_listing_at = 0;
  do
  :: product_listing_at < 8 -> product_listing_record.list_products_id[product_listing_at] = wire[at]; at = at + 1; product_listing_at = product_listing_at + 1
  :: else -> break
  od;
  product_listing_at = 0;
  do
  :: product_listing_at < 8 -> product_listing_record.product_id[product_listing_at] = wire[at]; at = at + 1; product_listing_at = product_listing_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Product Listing is what was written, byte for byte */
inline equal_product_listing(product_listing_read, product_listing_written) {
  product_listing_at = 0;
  do
  :: product_listing_at < 8 -> assert(product_listing_read.list_products_id[product_listing_at] == product_listing_written.list_products_id[product_listing_at]); product_listing_at = product_listing_at + 1
  :: else -> break
  od;
  product_listing_at = 0;
  do
  :: product_listing_at < 8 -> assert(product_listing_read.product_id[product_listing_at] == product_listing_written.product_id[product_listing_at]); product_listing_at = product_listing_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Product Listing End: 12 bytes ------------------------------------------- */

/* Product Listing End (BTP version 4 onward): terminates the reply to a List Products request */
typedef ProductListingEnd {
  byte list_products_id[8];
  byte product_count[4]
};

int product_listing_end_at;

/* every byte of Product Listing End set to one value */
inline fill_product_listing_end(product_listing_end_record, product_listing_end_value) {
  product_listing_end_at = 0;
  do
  :: product_listing_end_at < 8 -> product_listing_end_record.list_products_id[product_listing_end_at] = product_listing_end_value; product_listing_end_at = product_listing_end_at + 1
  :: else -> break
  od;
  product_listing_end_at = 0;
  do
  :: product_listing_end_at < 4 -> product_listing_end_record.product_count[product_listing_end_at] = product_listing_end_value; product_listing_end_at = product_listing_end_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Product Listing End set to where it lies, so a field read out of place says so */
inline ramp_product_listing_end(product_listing_end_record, product_listing_end_base) {
  product_listing_end_at = 0;
  do
  :: product_listing_end_at < 8 -> product_listing_end_record.list_products_id[product_listing_end_at] = (product_listing_end_base + 0 + product_listing_end_at + 1) % 256; product_listing_end_at = product_listing_end_at + 1
  :: else -> break
  od;
  product_listing_end_at = 0;
  do
  :: product_listing_end_at < 4 -> product_listing_end_record.product_count[product_listing_end_at] = (product_listing_end_base + 8 + product_listing_end_at + 1) % 256; product_listing_end_at = product_listing_end_at + 1
  :: else -> break
  od;
  skip
}

/* Product Listing End to the wire, 12 bytes from where the cursor stands */
inline encode_product_listing_end(product_listing_end_record) {
  product_listing_end_at = 0;
  do
  :: product_listing_end_at < 8 -> wire[at] = product_listing_end_record.list_products_id[product_listing_end_at]; at = at + 1; product_listing_end_at = product_listing_end_at + 1
  :: else -> break
  od;
  product_listing_end_at = 0;
  do
  :: product_listing_end_at < 4 -> wire[at] = product_listing_end_record.product_count[product_listing_end_at]; at = at + 1; product_listing_end_at = product_listing_end_at + 1
  :: else -> break
  od;
  skip
}

/* Product Listing End off the wire, 12 bytes from where the cursor stands */
inline decode_product_listing_end(product_listing_end_record) {
  product_listing_end_at = 0;
  do
  :: product_listing_end_at < 8 -> product_listing_end_record.list_products_id[product_listing_end_at] = wire[at]; at = at + 1; product_listing_end_at = product_listing_end_at + 1
  :: else -> break
  od;
  product_listing_end_at = 0;
  do
  :: product_listing_end_at < 4 -> product_listing_end_record.product_count[product_listing_end_at] = wire[at]; at = at + 1; product_listing_end_at = product_listing_end_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Product Listing End is what was written, byte for byte */
inline equal_product_listing_end(product_listing_end_read, product_listing_end_written) {
  product_listing_end_at = 0;
  do
  :: product_listing_end_at < 8 -> assert(product_listing_end_read.list_products_id[product_listing_end_at] == product_listing_end_written.list_products_id[product_listing_end_at]); product_listing_end_at = product_listing_end_at + 1
  :: else -> break
  od;
  product_listing_end_at = 0;
  do
  :: product_listing_end_at < 4 -> assert(product_listing_end_read.product_count[product_listing_end_at] == product_listing_end_written.product_count[product_listing_end_at]); product_listing_end_at = product_listing_end_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Trade: 29 bytes --------------------------------------------------------- */

/* Trade. Customers are not expected to mutate the book upon a trade: each is accompanied by the level updates that do, and trade updates from a match event are sent before them */
typedef Trade {
  byte ack_id[8];
  byte product_id[8];
  byte taker_side;
  byte price[8];
  byte quantity[4]
};

int trade_at;

/* every byte of Trade set to one value */
inline fill_trade(trade_record, trade_value) {
  trade_at = 0;
  do
  :: trade_at < 8 -> trade_record.ack_id[trade_at] = trade_value; trade_at = trade_at + 1
  :: else -> break
  od;
  trade_at = 0;
  do
  :: trade_at < 8 -> trade_record.product_id[trade_at] = trade_value; trade_at = trade_at + 1
  :: else -> break
  od;
  trade_record.taker_side = trade_value;
  trade_at = 0;
  do
  :: trade_at < 8 -> trade_record.price[trade_at] = trade_value; trade_at = trade_at + 1
  :: else -> break
  od;
  trade_at = 0;
  do
  :: trade_at < 4 -> trade_record.quantity[trade_at] = trade_value; trade_at = trade_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Trade set to where it lies, so a field read out of place says so */
inline ramp_trade(trade_record, trade_base) {
  trade_at = 0;
  do
  :: trade_at < 8 -> trade_record.ack_id[trade_at] = (trade_base + 0 + trade_at + 1) % 256; trade_at = trade_at + 1
  :: else -> break
  od;
  trade_at = 0;
  do
  :: trade_at < 8 -> trade_record.product_id[trade_at] = (trade_base + 8 + trade_at + 1) % 256; trade_at = trade_at + 1
  :: else -> break
  od;
  trade_record.taker_side = (trade_base + 16 + 1) % 256;
  trade_at = 0;
  do
  :: trade_at < 8 -> trade_record.price[trade_at] = (trade_base + 17 + trade_at + 1) % 256; trade_at = trade_at + 1
  :: else -> break
  od;
  trade_at = 0;
  do
  :: trade_at < 4 -> trade_record.quantity[trade_at] = (trade_base + 25 + trade_at + 1) % 256; trade_at = trade_at + 1
  :: else -> break
  od;
  skip
}

/* Trade to the wire, 29 bytes from where the cursor stands */
inline encode_trade(trade_record) {
  trade_at = 0;
  do
  :: trade_at < 8 -> wire[at] = trade_record.ack_id[trade_at]; at = at + 1; trade_at = trade_at + 1
  :: else -> break
  od;
  trade_at = 0;
  do
  :: trade_at < 8 -> wire[at] = trade_record.product_id[trade_at]; at = at + 1; trade_at = trade_at + 1
  :: else -> break
  od;
  wire[at] = trade_record.taker_side; at = at + 1;
  trade_at = 0;
  do
  :: trade_at < 8 -> wire[at] = trade_record.price[trade_at]; at = at + 1; trade_at = trade_at + 1
  :: else -> break
  od;
  trade_at = 0;
  do
  :: trade_at < 4 -> wire[at] = trade_record.quantity[trade_at]; at = at + 1; trade_at = trade_at + 1
  :: else -> break
  od;
  skip
}

/* Trade off the wire, 29 bytes from where the cursor stands */
inline decode_trade(trade_record) {
  trade_at = 0;
  do
  :: trade_at < 8 -> trade_record.ack_id[trade_at] = wire[at]; at = at + 1; trade_at = trade_at + 1
  :: else -> break
  od;
  trade_at = 0;
  do
  :: trade_at < 8 -> trade_record.product_id[trade_at] = wire[at]; at = at + 1; trade_at = trade_at + 1
  :: else -> break
  od;
  trade_record.taker_side = wire[at]; at = at + 1;
  trade_at = 0;
  do
  :: trade_at < 8 -> trade_record.price[trade_at] = wire[at]; at = at + 1; trade_at = trade_at + 1
  :: else -> break
  od;
  trade_at = 0;
  do
  :: trade_at < 4 -> trade_record.quantity[trade_at] = wire[at]; at = at + 1; trade_at = trade_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Trade is what was written, byte for byte */
inline equal_trade(trade_read, trade_written) {
  trade_at = 0;
  do
  :: trade_at < 8 -> assert(trade_read.ack_id[trade_at] == trade_written.ack_id[trade_at]); trade_at = trade_at + 1
  :: else -> break
  od;
  trade_at = 0;
  do
  :: trade_at < 8 -> assert(trade_read.product_id[trade_at] == trade_written.product_id[trade_at]); trade_at = trade_at + 1
  :: else -> break
  od;
  assert(trade_read.taker_side == trade_written.taker_side);
  trade_at = 0;
  do
  :: trade_at < 8 -> assert(trade_read.price[trade_at] == trade_written.price[trade_at]); trade_at = trade_at + 1
  :: else -> break
  od;
  trade_at = 0;
  do
  :: trade_at < 4 -> assert(trade_read.quantity[trade_at] == trade_written.quantity[trade_at]); trade_at = trade_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Level: 29 bytes --------------------------------------------------------- */

/* Level update: the current quantity at the respective price level, a cleared level a zero quantity */
typedef Level {
  byte ack_id[8];
  byte product_id[8];
  byte side;
  byte price[8];
  byte quantity[4]
};

int level_at;

/* every byte of Level set to one value */
inline fill_level(level_record, level_value) {
  level_at = 0;
  do
  :: level_at < 8 -> level_record.ack_id[level_at] = level_value; level_at = level_at + 1
  :: else -> break
  od;
  level_at = 0;
  do
  :: level_at < 8 -> level_record.product_id[level_at] = level_value; level_at = level_at + 1
  :: else -> break
  od;
  level_record.side = level_value;
  level_at = 0;
  do
  :: level_at < 8 -> level_record.price[level_at] = level_value; level_at = level_at + 1
  :: else -> break
  od;
  level_at = 0;
  do
  :: level_at < 4 -> level_record.quantity[level_at] = level_value; level_at = level_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Level set to where it lies, so a field read out of place says so */
inline ramp_level(level_record, level_base) {
  level_at = 0;
  do
  :: level_at < 8 -> level_record.ack_id[level_at] = (level_base + 0 + level_at + 1) % 256; level_at = level_at + 1
  :: else -> break
  od;
  level_at = 0;
  do
  :: level_at < 8 -> level_record.product_id[level_at] = (level_base + 8 + level_at + 1) % 256; level_at = level_at + 1
  :: else -> break
  od;
  level_record.side = (level_base + 16 + 1) % 256;
  level_at = 0;
  do
  :: level_at < 8 -> level_record.price[level_at] = (level_base + 17 + level_at + 1) % 256; level_at = level_at + 1
  :: else -> break
  od;
  level_at = 0;
  do
  :: level_at < 4 -> level_record.quantity[level_at] = (level_base + 25 + level_at + 1) % 256; level_at = level_at + 1
  :: else -> break
  od;
  skip
}

/* Level to the wire, 29 bytes from where the cursor stands */
inline encode_level(level_record) {
  level_at = 0;
  do
  :: level_at < 8 -> wire[at] = level_record.ack_id[level_at]; at = at + 1; level_at = level_at + 1
  :: else -> break
  od;
  level_at = 0;
  do
  :: level_at < 8 -> wire[at] = level_record.product_id[level_at]; at = at + 1; level_at = level_at + 1
  :: else -> break
  od;
  wire[at] = level_record.side; at = at + 1;
  level_at = 0;
  do
  :: level_at < 8 -> wire[at] = level_record.price[level_at]; at = at + 1; level_at = level_at + 1
  :: else -> break
  od;
  level_at = 0;
  do
  :: level_at < 4 -> wire[at] = level_record.quantity[level_at]; at = at + 1; level_at = level_at + 1
  :: else -> break
  od;
  skip
}

/* Level off the wire, 29 bytes from where the cursor stands */
inline decode_level(level_record) {
  level_at = 0;
  do
  :: level_at < 8 -> level_record.ack_id[level_at] = wire[at]; at = at + 1; level_at = level_at + 1
  :: else -> break
  od;
  level_at = 0;
  do
  :: level_at < 8 -> level_record.product_id[level_at] = wire[at]; at = at + 1; level_at = level_at + 1
  :: else -> break
  od;
  level_record.side = wire[at]; at = at + 1;
  level_at = 0;
  do
  :: level_at < 8 -> level_record.price[level_at] = wire[at]; at = at + 1; level_at = level_at + 1
  :: else -> break
  od;
  level_at = 0;
  do
  :: level_at < 4 -> level_record.quantity[level_at] = wire[at]; at = at + 1; level_at = level_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Level is what was written, byte for byte */
inline equal_level(level_read, level_written) {
  level_at = 0;
  do
  :: level_at < 8 -> assert(level_read.ack_id[level_at] == level_written.ack_id[level_at]); level_at = level_at + 1
  :: else -> break
  od;
  level_at = 0;
  do
  :: level_at < 8 -> assert(level_read.product_id[level_at] == level_written.product_id[level_at]); level_at = level_at + 1
  :: else -> break
  od;
  assert(level_read.side == level_written.side);
  level_at = 0;
  do
  :: level_at < 8 -> assert(level_read.price[level_at] == level_written.price[level_at]); level_at = level_at + 1
  :: else -> break
  od;
  level_at = 0;
  do
  :: level_at < 4 -> assert(level_read.quantity[level_at] == level_written.quantity[level_at]); level_at = level_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Block Trade: 28 bytes --------------------------------------------------- */

/* Block Trade: very similar to a Trade except that it does not have takerSide and does not interact with the book */
typedef BlockTrade {
  byte ack_id[8];
  byte product_id[8];
  byte price[8];
  byte quantity[4]
};

int block_trade_at;

/* every byte of Block Trade set to one value */
inline fill_block_trade(block_trade_record, block_trade_value) {
  block_trade_at = 0;
  do
  :: block_trade_at < 8 -> block_trade_record.ack_id[block_trade_at] = block_trade_value; block_trade_at = block_trade_at + 1
  :: else -> break
  od;
  block_trade_at = 0;
  do
  :: block_trade_at < 8 -> block_trade_record.product_id[block_trade_at] = block_trade_value; block_trade_at = block_trade_at + 1
  :: else -> break
  od;
  block_trade_at = 0;
  do
  :: block_trade_at < 8 -> block_trade_record.price[block_trade_at] = block_trade_value; block_trade_at = block_trade_at + 1
  :: else -> break
  od;
  block_trade_at = 0;
  do
  :: block_trade_at < 4 -> block_trade_record.quantity[block_trade_at] = block_trade_value; block_trade_at = block_trade_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Block Trade set to where it lies, so a field read out of place says so */
inline ramp_block_trade(block_trade_record, block_trade_base) {
  block_trade_at = 0;
  do
  :: block_trade_at < 8 -> block_trade_record.ack_id[block_trade_at] = (block_trade_base + 0 + block_trade_at + 1) % 256; block_trade_at = block_trade_at + 1
  :: else -> break
  od;
  block_trade_at = 0;
  do
  :: block_trade_at < 8 -> block_trade_record.product_id[block_trade_at] = (block_trade_base + 8 + block_trade_at + 1) % 256; block_trade_at = block_trade_at + 1
  :: else -> break
  od;
  block_trade_at = 0;
  do
  :: block_trade_at < 8 -> block_trade_record.price[block_trade_at] = (block_trade_base + 16 + block_trade_at + 1) % 256; block_trade_at = block_trade_at + 1
  :: else -> break
  od;
  block_trade_at = 0;
  do
  :: block_trade_at < 4 -> block_trade_record.quantity[block_trade_at] = (block_trade_base + 24 + block_trade_at + 1) % 256; block_trade_at = block_trade_at + 1
  :: else -> break
  od;
  skip
}

/* Block Trade to the wire, 28 bytes from where the cursor stands */
inline encode_block_trade(block_trade_record) {
  block_trade_at = 0;
  do
  :: block_trade_at < 8 -> wire[at] = block_trade_record.ack_id[block_trade_at]; at = at + 1; block_trade_at = block_trade_at + 1
  :: else -> break
  od;
  block_trade_at = 0;
  do
  :: block_trade_at < 8 -> wire[at] = block_trade_record.product_id[block_trade_at]; at = at + 1; block_trade_at = block_trade_at + 1
  :: else -> break
  od;
  block_trade_at = 0;
  do
  :: block_trade_at < 8 -> wire[at] = block_trade_record.price[block_trade_at]; at = at + 1; block_trade_at = block_trade_at + 1
  :: else -> break
  od;
  block_trade_at = 0;
  do
  :: block_trade_at < 4 -> wire[at] = block_trade_record.quantity[block_trade_at]; at = at + 1; block_trade_at = block_trade_at + 1
  :: else -> break
  od;
  skip
}

/* Block Trade off the wire, 28 bytes from where the cursor stands */
inline decode_block_trade(block_trade_record) {
  block_trade_at = 0;
  do
  :: block_trade_at < 8 -> block_trade_record.ack_id[block_trade_at] = wire[at]; at = at + 1; block_trade_at = block_trade_at + 1
  :: else -> break
  od;
  block_trade_at = 0;
  do
  :: block_trade_at < 8 -> block_trade_record.product_id[block_trade_at] = wire[at]; at = at + 1; block_trade_at = block_trade_at + 1
  :: else -> break
  od;
  block_trade_at = 0;
  do
  :: block_trade_at < 8 -> block_trade_record.price[block_trade_at] = wire[at]; at = at + 1; block_trade_at = block_trade_at + 1
  :: else -> break
  od;
  block_trade_at = 0;
  do
  :: block_trade_at < 4 -> block_trade_record.quantity[block_trade_at] = wire[at]; at = at + 1; block_trade_at = block_trade_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Block Trade is what was written, byte for byte */
inline equal_block_trade(block_trade_read, block_trade_written) {
  block_trade_at = 0;
  do
  :: block_trade_at < 8 -> assert(block_trade_read.ack_id[block_trade_at] == block_trade_written.ack_id[block_trade_at]); block_trade_at = block_trade_at + 1
  :: else -> break
  od;
  block_trade_at = 0;
  do
  :: block_trade_at < 8 -> assert(block_trade_read.product_id[block_trade_at] == block_trade_written.product_id[block_trade_at]); block_trade_at = block_trade_at + 1
  :: else -> break
  od;
  block_trade_at = 0;
  do
  :: block_trade_at < 8 -> assert(block_trade_read.price[block_trade_at] == block_trade_written.price[block_trade_at]); block_trade_at = block_trade_at + 1
  :: else -> break
  od;
  block_trade_at = 0;
  do
  :: block_trade_at < 4 -> assert(block_trade_read.quantity[block_trade_at] == block_trade_written.quantity[block_trade_at]); block_trade_at = block_trade_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Login Request: 41 bytes ------------------------------------------------- */

/* Login request. The Bitnomial trading system requires a Connection to be provisioned in order to login; ConnectionIDs are provided as a hex-encoded byte string that must be converted into a single uint64, and AuthTokens as hex-encoded byte strings */
typedef LoginRequest {
  byte connection_id[8];
  byte auth_token[32];
  byte heartbeat_interval
};

int login_request_at;

/* every byte of Login Request set to one value */
inline fill_login_request(login_request_record, login_request_value) {
  login_request_at = 0;
  do
  :: login_request_at < 8 -> login_request_record.connection_id[login_request_at] = login_request_value; login_request_at = login_request_at + 1
  :: else -> break
  od;
  login_request_at = 0;
  do
  :: login_request_at < 32 -> login_request_record.auth_token[login_request_at] = login_request_value; login_request_at = login_request_at + 1
  :: else -> break
  od;
  login_request_record.heartbeat_interval = login_request_value;
  skip
}

/* each byte of Login Request set to where it lies, so a field read out of place says so */
inline ramp_login_request(login_request_record, login_request_base) {
  login_request_at = 0;
  do
  :: login_request_at < 8 -> login_request_record.connection_id[login_request_at] = (login_request_base + 0 + login_request_at + 1) % 256; login_request_at = login_request_at + 1
  :: else -> break
  od;
  login_request_at = 0;
  do
  :: login_request_at < 32 -> login_request_record.auth_token[login_request_at] = (login_request_base + 8 + login_request_at + 1) % 256; login_request_at = login_request_at + 1
  :: else -> break
  od;
  login_request_record.heartbeat_interval = (login_request_base + 40 + 1) % 256;
  skip
}

/* Login Request to the wire, 41 bytes from where the cursor stands */
inline encode_login_request(login_request_record) {
  login_request_at = 0;
  do
  :: login_request_at < 8 -> wire[at] = login_request_record.connection_id[login_request_at]; at = at + 1; login_request_at = login_request_at + 1
  :: else -> break
  od;
  login_request_at = 0;
  do
  :: login_request_at < 32 -> wire[at] = login_request_record.auth_token[login_request_at]; at = at + 1; login_request_at = login_request_at + 1
  :: else -> break
  od;
  wire[at] = login_request_record.heartbeat_interval; at = at + 1;
  skip
}

/* Login Request off the wire, 41 bytes from where the cursor stands */
inline decode_login_request(login_request_record) {
  login_request_at = 0;
  do
  :: login_request_at < 8 -> login_request_record.connection_id[login_request_at] = wire[at]; at = at + 1; login_request_at = login_request_at + 1
  :: else -> break
  od;
  login_request_at = 0;
  do
  :: login_request_at < 32 -> login_request_record.auth_token[login_request_at] = wire[at]; at = at + 1; login_request_at = login_request_at + 1
  :: else -> break
  od;
  login_request_record.heartbeat_interval = wire[at]; at = at + 1;
  skip
}

/* what was read of Login Request is what was written, byte for byte */
inline equal_login_request(login_request_read, login_request_written) {
  login_request_at = 0;
  do
  :: login_request_at < 8 -> assert(login_request_read.connection_id[login_request_at] == login_request_written.connection_id[login_request_at]); login_request_at = login_request_at + 1
  :: else -> break
  od;
  login_request_at = 0;
  do
  :: login_request_at < 32 -> assert(login_request_read.auth_token[login_request_at] == login_request_written.auth_token[login_request_at]); login_request_at = login_request_at + 1
  :: else -> break
  od;
  assert(login_request_read.heartbeat_interval == login_request_written.heartbeat_interval);
  skip
}

/* ---- Logout Request: 1 bytes ------------------------------------------------- */

/* Logout request */
typedef LogoutRequest {
  byte persist_orders
};

/* every byte of Logout Request set to one value */
inline fill_logout_request(logout_request_record, logout_request_value) {
  logout_request_record.persist_orders = logout_request_value;
  skip
}

/* each byte of Logout Request set to where it lies, so a field read out of place says so */
inline ramp_logout_request(logout_request_record, logout_request_base) {
  logout_request_record.persist_orders = (logout_request_base + 0 + 1) % 256;
  skip
}

/* Logout Request to the wire, 1 bytes from where the cursor stands */
inline encode_logout_request(logout_request_record) {
  wire[at] = logout_request_record.persist_orders; at = at + 1;
  skip
}

/* Logout Request off the wire, 1 bytes from where the cursor stands */
inline decode_logout_request(logout_request_record) {
  logout_request_record.persist_orders = wire[at]; at = at + 1;
  skip
}

/* what was read of Logout Request is what was written, byte for byte */
inline equal_logout_request(logout_request_read, logout_request_written) {
  assert(logout_request_read.persist_orders == logout_request_written.persist_orders);
  skip
}

/* ---- Login Logout Reject: 1 bytes -------------------------------------------- */

/* Login/out reply: the login or logout is rejected */
typedef LoginLogoutReject {
  byte reject_reason
};

/* every byte of Login Logout Reject set to one value */
inline fill_login_logout_reject(login_logout_reject_record, login_logout_reject_value) {
  login_logout_reject_record.reject_reason = login_logout_reject_value;
  skip
}

/* each byte of Login Logout Reject set to where it lies, so a field read out of place says so */
inline ramp_login_logout_reject(login_logout_reject_record, login_logout_reject_base) {
  login_logout_reject_record.reject_reason = (login_logout_reject_base + 0 + 1) % 256;
  skip
}

/* Login Logout Reject to the wire, 1 bytes from where the cursor stands */
inline encode_login_logout_reject(login_logout_reject_record) {
  wire[at] = login_logout_reject_record.reject_reason; at = at + 1;
  skip
}

/* Login Logout Reject off the wire, 1 bytes from where the cursor stands */
inline decode_login_logout_reject(login_logout_reject_record) {
  login_logout_reject_record.reject_reason = wire[at]; at = at + 1;
  skip
}

/* what was read of Login Logout Reject is what was written, byte for byte */
inline equal_login_logout_reject(login_logout_reject_read, login_logout_reject_written) {
  assert(login_logout_reject_read.reject_reason == login_logout_reject_written.reject_reason);
  skip
}

/* ---- Market State Message: 17 bytes ------------------------------------------ */

/* Market state update, sent over the order entry and pricefeed connections with the same structure. Only Close is useful when constructing the book: it destroys the book, where Open and Halt do not alter it */
typedef MarketStateMessage {
  byte market_state;
  byte ack_id[8];
  byte product_id[8]
};

int market_state_message_at;

/* every byte of Market State Message set to one value */
inline fill_market_state_message(market_state_message_record, market_state_message_value) {
  market_state_message_record.market_state = market_state_message_value;
  market_state_message_at = 0;
  do
  :: market_state_message_at < 8 -> market_state_message_record.ack_id[market_state_message_at] = market_state_message_value; market_state_message_at = market_state_message_at + 1
  :: else -> break
  od;
  market_state_message_at = 0;
  do
  :: market_state_message_at < 8 -> market_state_message_record.product_id[market_state_message_at] = market_state_message_value; market_state_message_at = market_state_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Market State Message set to where it lies, so a field read out of place says so */
inline ramp_market_state_message(market_state_message_record, market_state_message_base) {
  market_state_message_record.market_state = (market_state_message_base + 0 + 1) % 256;
  market_state_message_at = 0;
  do
  :: market_state_message_at < 8 -> market_state_message_record.ack_id[market_state_message_at] = (market_state_message_base + 1 + market_state_message_at + 1) % 256; market_state_message_at = market_state_message_at + 1
  :: else -> break
  od;
  market_state_message_at = 0;
  do
  :: market_state_message_at < 8 -> market_state_message_record.product_id[market_state_message_at] = (market_state_message_base + 9 + market_state_message_at + 1) % 256; market_state_message_at = market_state_message_at + 1
  :: else -> break
  od;
  skip
}

/* Market State Message to the wire, 17 bytes from where the cursor stands */
inline encode_market_state_message(market_state_message_record) {
  wire[at] = market_state_message_record.market_state; at = at + 1;
  market_state_message_at = 0;
  do
  :: market_state_message_at < 8 -> wire[at] = market_state_message_record.ack_id[market_state_message_at]; at = at + 1; market_state_message_at = market_state_message_at + 1
  :: else -> break
  od;
  market_state_message_at = 0;
  do
  :: market_state_message_at < 8 -> wire[at] = market_state_message_record.product_id[market_state_message_at]; at = at + 1; market_state_message_at = market_state_message_at + 1
  :: else -> break
  od;
  skip
}

/* Market State Message off the wire, 17 bytes from where the cursor stands */
inline decode_market_state_message(market_state_message_record) {
  market_state_message_record.market_state = wire[at]; at = at + 1;
  market_state_message_at = 0;
  do
  :: market_state_message_at < 8 -> market_state_message_record.ack_id[market_state_message_at] = wire[at]; at = at + 1; market_state_message_at = market_state_message_at + 1
  :: else -> break
  od;
  market_state_message_at = 0;
  do
  :: market_state_message_at < 8 -> market_state_message_record.product_id[market_state_message_at] = wire[at]; at = at + 1; market_state_message_at = market_state_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Market State Message is what was written, byte for byte */
inline equal_market_state_message(market_state_message_read, market_state_message_written) {
  assert(market_state_message_read.market_state == market_state_message_written.market_state);
  market_state_message_at = 0;
  do
  :: market_state_message_at < 8 -> assert(market_state_message_read.ack_id[market_state_message_at] == market_state_message_written.ack_id[market_state_message_at]); market_state_message_at = market_state_message_at + 1
  :: else -> break
  od;
  market_state_message_at = 0;
  do
  :: market_state_message_at < 8 -> assert(market_state_message_read.product_id[market_state_message_at] == market_state_message_written.product_id[market_state_message_at]); market_state_message_at = market_state_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Disconnect Message: 9 bytes --------------------------------------------- */

/* Disconnect message: an order entry gateway or pricefeed may disconnect a connection at any time for the Disconnect Reasons */
typedef DisconnectMessage {
  byte disconnect_reason;
  byte expected_sequence_id[4];
  byte actual_sequence_id[4]
};

int disconnect_message_at;

/* every byte of Disconnect Message set to one value */
inline fill_disconnect_message(disconnect_message_record, disconnect_message_value) {
  disconnect_message_record.disconnect_reason = disconnect_message_value;
  disconnect_message_at = 0;
  do
  :: disconnect_message_at < 4 -> disconnect_message_record.expected_sequence_id[disconnect_message_at] = disconnect_message_value; disconnect_message_at = disconnect_message_at + 1
  :: else -> break
  od;
  disconnect_message_at = 0;
  do
  :: disconnect_message_at < 4 -> disconnect_message_record.actual_sequence_id[disconnect_message_at] = disconnect_message_value; disconnect_message_at = disconnect_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Disconnect Message set to where it lies, so a field read out of place says so */
inline ramp_disconnect_message(disconnect_message_record, disconnect_message_base) {
  disconnect_message_record.disconnect_reason = (disconnect_message_base + 0 + 1) % 256;
  disconnect_message_at = 0;
  do
  :: disconnect_message_at < 4 -> disconnect_message_record.expected_sequence_id[disconnect_message_at] = (disconnect_message_base + 1 + disconnect_message_at + 1) % 256; disconnect_message_at = disconnect_message_at + 1
  :: else -> break
  od;
  disconnect_message_at = 0;
  do
  :: disconnect_message_at < 4 -> disconnect_message_record.actual_sequence_id[disconnect_message_at] = (disconnect_message_base + 5 + disconnect_message_at + 1) % 256; disconnect_message_at = disconnect_message_at + 1
  :: else -> break
  od;
  skip
}

/* Disconnect Message to the wire, 9 bytes from where the cursor stands */
inline encode_disconnect_message(disconnect_message_record) {
  wire[at] = disconnect_message_record.disconnect_reason; at = at + 1;
  disconnect_message_at = 0;
  do
  :: disconnect_message_at < 4 -> wire[at] = disconnect_message_record.expected_sequence_id[disconnect_message_at]; at = at + 1; disconnect_message_at = disconnect_message_at + 1
  :: else -> break
  od;
  disconnect_message_at = 0;
  do
  :: disconnect_message_at < 4 -> wire[at] = disconnect_message_record.actual_sequence_id[disconnect_message_at]; at = at + 1; disconnect_message_at = disconnect_message_at + 1
  :: else -> break
  od;
  skip
}

/* Disconnect Message off the wire, 9 bytes from where the cursor stands */
inline decode_disconnect_message(disconnect_message_record) {
  disconnect_message_record.disconnect_reason = wire[at]; at = at + 1;
  disconnect_message_at = 0;
  do
  :: disconnect_message_at < 4 -> disconnect_message_record.expected_sequence_id[disconnect_message_at] = wire[at]; at = at + 1; disconnect_message_at = disconnect_message_at + 1
  :: else -> break
  od;
  disconnect_message_at = 0;
  do
  :: disconnect_message_at < 4 -> disconnect_message_record.actual_sequence_id[disconnect_message_at] = wire[at]; at = at + 1; disconnect_message_at = disconnect_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Disconnect Message is what was written, byte for byte */
inline equal_disconnect_message(disconnect_message_read, disconnect_message_written) {
  assert(disconnect_message_read.disconnect_reason == disconnect_message_written.disconnect_reason);
  disconnect_message_at = 0;
  do
  :: disconnect_message_at < 4 -> assert(disconnect_message_read.expected_sequence_id[disconnect_message_at] == disconnect_message_written.expected_sequence_id[disconnect_message_at]); disconnect_message_at = disconnect_message_at + 1
  :: else -> break
  od;
  disconnect_message_at = 0;
  do
  :: disconnect_message_at < 4 -> assert(disconnect_message_read.actual_sequence_id[disconnect_message_at] == disconnect_message_written.actual_sequence_id[disconnect_message_at]); disconnect_message_at = disconnect_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- What spin checks -------------------------------------------------------- */

/* Btp Header: encoded, read back, and compared */
proctype check_btp_header() {
  BtpHeader btp_header_sent;
  BtpHeader btp_header_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_btp_header(btp_header_sent, 0)
  :: pattern == 1 -> fill_btp_header(btp_header_sent, 32)
  :: pattern == 2 -> fill_btp_header(btp_header_sent, 255)
  :: else -> ramp_btp_header(btp_header_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_btp_header(btp_header_sent);
    assert(at == 12);
    at = 0;
    decode_btp_header(btp_header_got);
    assert(at == 12);
    equal_btp_header(btp_header_got, btp_header_sent)
  }
}

/* List Products Request: encoded, read back, and compared */
proctype check_list_products_request() {
  ListProductsRequest list_products_request_sent;
  ListProductsRequest list_products_request_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_list_products_request(list_products_request_sent, 0)
  :: pattern == 1 -> fill_list_products_request(list_products_request_sent, 32)
  :: pattern == 2 -> fill_list_products_request(list_products_request_sent, 255)
  :: else -> ramp_list_products_request(list_products_request_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_list_products_request(list_products_request_sent);
    assert(at == 8);
    at = 0;
    decode_list_products_request(list_products_request_got);
    assert(at == 8);
    equal_list_products_request(list_products_request_got, list_products_request_sent)
  }
}

/* Product Listing: encoded, read back, and compared */
proctype check_product_listing() {
  ProductListing product_listing_sent;
  ProductListing product_listing_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_product_listing(product_listing_sent, 0)
  :: pattern == 1 -> fill_product_listing(product_listing_sent, 32)
  :: pattern == 2 -> fill_product_listing(product_listing_sent, 255)
  :: else -> ramp_product_listing(product_listing_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_product_listing(product_listing_sent);
    assert(at == 16);
    at = 0;
    decode_product_listing(product_listing_got);
    assert(at == 16);
    equal_product_listing(product_listing_got, product_listing_sent)
  }
}

/* Product Listing End: encoded, read back, and compared */
proctype check_product_listing_end() {
  ProductListingEnd product_listing_end_sent;
  ProductListingEnd product_listing_end_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_product_listing_end(product_listing_end_sent, 0)
  :: pattern == 1 -> fill_product_listing_end(product_listing_end_sent, 32)
  :: pattern == 2 -> fill_product_listing_end(product_listing_end_sent, 255)
  :: else -> ramp_product_listing_end(product_listing_end_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_product_listing_end(product_listing_end_sent);
    assert(at == 12);
    at = 0;
    decode_product_listing_end(product_listing_end_got);
    assert(at == 12);
    equal_product_listing_end(product_listing_end_got, product_listing_end_sent)
  }
}

/* Trade: encoded, read back, and compared */
proctype check_trade() {
  Trade trade_sent;
  Trade trade_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_trade(trade_sent, 0)
  :: pattern == 1 -> fill_trade(trade_sent, 32)
  :: pattern == 2 -> fill_trade(trade_sent, 255)
  :: else -> ramp_trade(trade_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_trade(trade_sent);
    assert(at == 29);
    at = 0;
    decode_trade(trade_got);
    assert(at == 29);
    equal_trade(trade_got, trade_sent)
  }
}

/* Level: encoded, read back, and compared */
proctype check_level() {
  Level level_sent;
  Level level_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_level(level_sent, 0)
  :: pattern == 1 -> fill_level(level_sent, 32)
  :: pattern == 2 -> fill_level(level_sent, 255)
  :: else -> ramp_level(level_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_level(level_sent);
    assert(at == 29);
    at = 0;
    decode_level(level_got);
    assert(at == 29);
    equal_level(level_got, level_sent)
  }
}

/* Block Trade: encoded, read back, and compared */
proctype check_block_trade() {
  BlockTrade block_trade_sent;
  BlockTrade block_trade_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_block_trade(block_trade_sent, 0)
  :: pattern == 1 -> fill_block_trade(block_trade_sent, 32)
  :: pattern == 2 -> fill_block_trade(block_trade_sent, 255)
  :: else -> ramp_block_trade(block_trade_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_block_trade(block_trade_sent);
    assert(at == 28);
    at = 0;
    decode_block_trade(block_trade_got);
    assert(at == 28);
    equal_block_trade(block_trade_got, block_trade_sent)
  }
}

/* Login Request: encoded, read back, and compared */
proctype check_login_request() {
  LoginRequest login_request_sent;
  LoginRequest login_request_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_login_request(login_request_sent, 0)
  :: pattern == 1 -> fill_login_request(login_request_sent, 32)
  :: pattern == 2 -> fill_login_request(login_request_sent, 255)
  :: else -> ramp_login_request(login_request_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_login_request(login_request_sent);
    assert(at == 41);
    at = 0;
    decode_login_request(login_request_got);
    assert(at == 41);
    equal_login_request(login_request_got, login_request_sent)
  }
}

/* Logout Request: encoded, read back, and compared */
proctype check_logout_request() {
  LogoutRequest logout_request_sent;
  LogoutRequest logout_request_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_logout_request(logout_request_sent, 0)
  :: pattern == 1 -> fill_logout_request(logout_request_sent, 32)
  :: pattern == 2 -> fill_logout_request(logout_request_sent, 255)
  :: else -> ramp_logout_request(logout_request_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_logout_request(logout_request_sent);
    assert(at == 1);
    at = 0;
    decode_logout_request(logout_request_got);
    assert(at == 1);
    equal_logout_request(logout_request_got, logout_request_sent)
  }
}

/* Login Logout Reject: encoded, read back, and compared */
proctype check_login_logout_reject() {
  LoginLogoutReject login_logout_reject_sent;
  LoginLogoutReject login_logout_reject_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_login_logout_reject(login_logout_reject_sent, 0)
  :: pattern == 1 -> fill_login_logout_reject(login_logout_reject_sent, 32)
  :: pattern == 2 -> fill_login_logout_reject(login_logout_reject_sent, 255)
  :: else -> ramp_login_logout_reject(login_logout_reject_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_login_logout_reject(login_logout_reject_sent);
    assert(at == 1);
    at = 0;
    decode_login_logout_reject(login_logout_reject_got);
    assert(at == 1);
    equal_login_logout_reject(login_logout_reject_got, login_logout_reject_sent)
  }
}

/* Market State Message: encoded, read back, and compared */
proctype check_market_state_message() {
  MarketStateMessage market_state_message_sent;
  MarketStateMessage market_state_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_market_state_message(market_state_message_sent, 0)
  :: pattern == 1 -> fill_market_state_message(market_state_message_sent, 32)
  :: pattern == 2 -> fill_market_state_message(market_state_message_sent, 255)
  :: else -> ramp_market_state_message(market_state_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_market_state_message(market_state_message_sent);
    assert(at == 17);
    at = 0;
    decode_market_state_message(market_state_message_got);
    assert(at == 17);
    equal_market_state_message(market_state_message_got, market_state_message_sent)
  }
}

/* Disconnect Message: encoded, read back, and compared */
proctype check_disconnect_message() {
  DisconnectMessage disconnect_message_sent;
  DisconnectMessage disconnect_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_disconnect_message(disconnect_message_sent, 0)
  :: pattern == 1 -> fill_disconnect_message(disconnect_message_sent, 32)
  :: pattern == 2 -> fill_disconnect_message(disconnect_message_sent, 255)
  :: else -> ramp_disconnect_message(disconnect_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_disconnect_message(disconnect_message_sent);
    assert(at == 9);
    at = 0;
    decode_disconnect_message(disconnect_message_got);
    assert(at == 9);
    equal_disconnect_message(disconnect_message_got, disconnect_message_sent)
  }
}

/* one checking process, chosen nondeterministically, so every one of them runs */
init {
  if
  :: run check_btp_header()
  :: run check_list_products_request()
  :: run check_product_listing()
  :: run check_product_listing_end()
  :: run check_trade()
  :: run check_level()
  :: run check_block_trade()
  :: run check_login_request()
  :: run check_logout_request()
  :: run check_login_logout_reject()
  :: run check_market_state_message()
  :: run check_disconnect_message()
  fi
}
