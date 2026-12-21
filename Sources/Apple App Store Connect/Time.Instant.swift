import IETF_RFC_3339
import JSON
import JSON_IETF_RFC_3339
import Time

extension Time.Instant {
    init?(stated json: JSON) throws(JSON.Error) {
        guard !json.isNull else { return nil }
        self.init(try IETF.RFC.`3339`.DateTime(json: json))
    }
}
