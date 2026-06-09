class Problem < ApplicationRecord
    def self.search(query)
        if query.present?
            where("title LIKE ? OR algorithm LIKE ? OR difficulty LIKE ?","%#{query}%","%#{query}%","%#{query}%")
        else
            all
        end
    end
end
