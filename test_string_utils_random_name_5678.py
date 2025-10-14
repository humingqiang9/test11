import pytest
from string_utils import reverse_string

def test_reverse_string():
    """Test the reverse_string function."""
    assert reverse_string("hello") == "olleh"
    assert reverse_string("world") == "dlrow"
    assert reverse_string("") == ""
    assert reverse_string("a") == "a"
    assert reverse_string("12345") == "54321"

if __name__ == "__main__":
    pytest.main()
