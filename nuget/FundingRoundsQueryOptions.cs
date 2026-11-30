using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.FundingRounds
{
    /// <summary>
    /// Query options for the Funding Rounds API
    /// </summary>
    public class FundingRoundsQueryOptions
    {
        /// <summary>
        /// The issuer's SEC Central Index Key, with or without leading zeros. Find it with the name search.
        /// </summary>
        [JsonProperty("cik")]
        public string Cik { get; set; }
    }
}
