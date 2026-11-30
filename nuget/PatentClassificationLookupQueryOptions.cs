using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.PatentClassificationLookup
{
    /// <summary>
    /// Query options for the Patent Classification Lookup API
    /// </summary>
    public class PatentClassificationLookupQueryOptions
    {
        /// <summary>
        /// CPC section, class, subclass or group, for example H01M10/613
        /// </summary>
        [JsonProperty("code")]
        public string Code { get; set; }

        /// <summary>
        /// Words to find in subclass titles, for example battery
        /// </summary>
        [JsonProperty("search")]
        public string Search { get; set; }
    }
}
