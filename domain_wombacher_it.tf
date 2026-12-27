# SPDX-FileCopyrightText: 2026 Dominik Wombacher <dominik@wombacher.cc>
#
# SPDX-License-Identifier: Apache-2.0

module "wombacher_it" {
  source      = "./modules/domains"
  domain_name = "wombacher.it"
  extra_data = {
    "EU-COUNTRY-OF-CITIZENSHIP" : "DE",
    "VAT-NUMBER" : "DE814816472",
  }
  nameservers = [
    "ns1.wombacher.it",
    "ns2.wombacher.it",
    "ns3.wombacher.it"
  ]
  contacts_registrant = "787984"
  # .it domain doesn't seem to have admin, tech and billing contact anymore
  # set to 0 to avoid constant changes on apply
  contacts_admin   = "0"
  contacts_tech    = "0"
  contacts_billing = "0"
  soa_mail         = "hostmaster@wombacher.it"
  caa_iodef_mailto = "team@wombacher.it"
}
