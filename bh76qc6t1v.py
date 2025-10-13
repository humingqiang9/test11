# Scraper script generated randomly
# URL: {url}
# Title found: {title}

import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_title(url):
    """Scrapes the title from a given URL."""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        soup = BeautifulSoup(response.text, 'html.parser')
        title_tag = soup.find('title')
        if title_tag:
            return title_tag.get_text(strip=True)
        else:
            return "No title found"
    except requests.exceptions.RequestException as e:
        print(f"Error fetching {url}: {e}")
        return None

def main():
    # Example URL, replace with the target URL
    url = 'https://example.com'
    title = scrape_page_title(url)
    if title:
        print(f"Title of {url}: {title}")

        # Generate a random filename
        random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
        print(f"Saving script to: {random_filename}")

        # Save this script with the random filename
        with open(random_filename, 'w') as f:
            f.write('# Scraper script generated randomly\n')
            f.write('# URL: {url}\n')
            f.write('# Title found: {title}\n\n')
            with open(__file__, 'r') as current_file:
                f.write(current_file.read())

        print(f"Script saved successfully as {random_filename}!")

if __name__ == "__main__":
    main()
