# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "apiverve_fundingrounds"
  spec.version       = "1.2.7"
  spec.authors       = ["APIVerve"]
  spec.email         = ["hello@apiverve.com"]

  spec.summary       = "Funding Rounds API - Ruby Client"
  spec.description   = "Funding Rounds returns the SEC Form D notices that private companies and funds file when they raise money under Regulation D: offering size, amount sold, amount remaining, number of investors, minimum investment, securities offered, exemptions claimed, industry and date of first sale, with the issuer's address and filing history. Search by company name or look up by SEC CIK."
  spec.homepage      = "https://apiverve.com/marketplace/fundingrounds?utm_source=ruby&utm_medium=referral&utm_content=homepage"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 2.7.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/apiverve/fundingrounds-API/tree/main/ruby"
  spec.metadata["changelog_uri"] = "https://apiverve.com/changelog"
  spec.metadata["documentation_uri"] = "https://docs.apiverve.com/ref/fundingrounds"

  spec.files = Dir.glob("{lib}/**/*") + %w[README.md LICENSE]
  spec.require_paths = ["lib"]

  spec.add_dependency "faraday", ">= 1.0", "< 3.0"
  spec.add_dependency "faraday-multipart", "~> 1.0"
  spec.add_dependency "json", "~> 2.0"
end
