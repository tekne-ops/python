import typer

app = typer.Typer(help="CLI for tekne_tools – a combined library and command-line tool.")


@app.command()
def hello(name: str = "world") -> None:
    """Print a greeting."""
    typer.echo(f"Hello, {name}!")


@app.command()
def version() -> None:
    """Show version."""
    from . import __version__

    typer.echo(__version__)


if __name__ == "__main__":
    app()
