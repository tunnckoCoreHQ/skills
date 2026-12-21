fn version() -> &'static str {
    env!("CARGO_PKG_VERSION")
}

fn main() {
    println!("{}", version());
}

#[cfg(test)]
mod tests {
    #[test]
    fn has_a_version() {
        assert!(!super::version().is_empty());
    }
}
